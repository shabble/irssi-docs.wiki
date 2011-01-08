#!/usr/bin/env perl

use strict;
use warnings;

use Text::Template;

use File::Find;
use File::Spec;
use File::Temp qw/tempfile/;
use File::Copy;

my $dir = $ARGV[0] // File::Spec->catfile($ENV{HOME}, qw/projects irssi-docs.wiki/);

File::Find::find(\&process_file, ($dir));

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

    print "Going to process: $file\n";
    open my $rfh, '<', $fullname or die "Couldn't open $fullname: $!";
#    my ($outfh, $outfile) = tempfile();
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
            my $header = build_header($page_title);
            print $wfh $header;
            $done_header = 1;
            print STDERR "Added header successfully\n";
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

    move($outname, $fullname);

    exit 1;
}

sub build_header {
    my ($title) = @_;

    $title //= 'UNKNOWN PAGE';

    my @title_crumbs = split /::/, $title;

    my $template_file = File::Spec->catfile($dir, 'tools', '_header.tt');

    my $template = Text::Template->new(type   => 'FILE',
                                       source => $template_file);

    my %vars = 
      (
       time => time(),
      );
    my $header = $template->fill_in(HASH => \%vars);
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
