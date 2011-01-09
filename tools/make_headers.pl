#!/usr/bin/env perl

use strict;
use warnings;

use Text::Template;

use File::Find;
use File::Spec;
use File::Copy;

use lib qw(tools/lib lib);
use PodIndexer;

use Getopt::Long;

# getopt variables
my ($o_dir, $o_clear, $o_crumbs, $o_index);

GetOptions("dir=s" => \$o_dir,
           "bread-crumbs" => \$o_crumbs,
           'index' => \$o_index,
           'clear' => \$o_clear,
           'help' => \&show_help
          );

$o_dir //= File::Spec->catfile($ENV{HOME}, qw/projects irssi-docs.wiki/);

die "Cannot use --clear and --bread-crumbs or --index together"
  if $o_clear and ($o_crumbs or $o_index);

$o_crumbs //= 1 unless $o_clear;

File::Find::find(\&process_file, ($o_dir));

sub show_help {
    my @lines =
      (
       " --dir=SOME_DIR -- location to start searching for .pod files from.",
       " --bread-crumbs -- enable generation of ''breadcrumb'' navigation links",
       " --index        -- generate indexes for =head<N> items.",
       " --clear        -- remove all content from the header markers.",
       "",
      );
    print STDERR join ("\n", @lines);
    exit 0;
}
sub process_file {
    my $file     = $_;
    my $dir      = $File::Find::dir;
    my $fullname = $File::Find::name;

    # ignore ourselves
    return if $dir =~ m/tools$/;

    # only files
    return unless -f $fullname;

    # only operate on pod files
    return unless $file =~ m/\.pod$/;

    #    return unless $file =~ m/Ban\.pod/;

    print "Going to process: $file\n";
    open my $rfh, '<', $fullname or die "Couldn't open $fullname: $!";
    my $outname = $fullname . '.idx';
    open my $wfh, '>', $outname or die "Couldn't open $outname: $!";

    my $in_header_block = 0;
    my $done_header = 0;
    my $page_title;


    while (my $line = <$rfh>) {

        if (not $page_title and $line =~ m/^=head1 (.*)$/) {
            $page_title = $1;
        }

        if ($line =~ m/X<begin header>/) {
            $in_header_block = 1;
        }

        if ($in_header_block and not $done_header) {
            if ($o_crumbs and not $o_clear) {
                my $header = build_header($fullname, $page_title);
                print $wfh $header;
                print STDERR "Added header successfully\n";
            } else {
                print $wfh "X<begin header>\n";
                print $wfh "X<end header>\n";
                print STDERR "Removed all headers from $file\n";
            }

            $done_header = 1;
        } elsif ($in_header_block) {

            if ($line =~ m/X<end header>/) {
                $in_header_block = 0;
            }
            next;
        } else {
            print $wfh $line;
        }


    }
    close $rfh;
    close $wfh;
    if ($done_header) {
        move($outname, $fullname);
    } else {
        print STDERR "Failed to add header.\n";
    }

    #    exit 1;
}

sub build_header {
    my ($fullname, $title) = @_;

    my $template_vars = { use_crumbs => 0 };

    $title //= 'UNKNOWN PAGE';

    print STDERR "title is $title\n";

    my @title_crumbs = split /::/, $title;

    # the first crumb should be Irssi, or we don't use them.
    if ($title_crumbs[0] eq 'Irssi') {
        pop @title_crumbs;      # we don't want ourselves listed

        print STDERR "Going to use breadcrumbs: " . join(", ", @title_crumbs) . "\n";

        $template_vars->{use_crumbs} = 1;
        $template_vars->{crumbs} = \@title_crumbs;
    }


    my $template_file = File::Spec->catfile($o_dir, 'tools', '_header.tt');

    my $template = Text::Template->new(type   => 'FILE',
                                       source => $template_file);
    $template_vars->{time} = time();
    my $index = '';
    if ($o_index) {
        $index = build_index($fullname);
    }
    $template_vars->{index} = $index;

    my $header = $template->fill_in(HASH => $template_vars);
    if (not defined $header) {
        my $header = join ("\n",
                           ("X<begin header>",
                            "Header Failed: $Text::Template::ERROR",
                            "X<end header>",
                            "",
                           ));
    }
    return $header;
}

sub build_index {
    my ($file) = @_;
    my $indexer = PodIndexer->new;
    $indexer->parse_from_file($file);
    return $indexer->index_as_html($file, [qw/head2 head3 head4/]);

}
