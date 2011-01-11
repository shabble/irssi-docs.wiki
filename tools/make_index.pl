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

create_index_file();

my $complete_index = {};


sub create_index_file {
    File::Find::find(\&process_file, ($o_dir));
    my $data = process_index_pages($complete_index);

    open my $fh, '>', File::Spec->catfile($o_dir, 'Index.md')
      or die "Couldn't open index file for writing: $!";

    print $fh $data;

    close $fh;

    print STDERR "All Done\n";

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
    print STDERR "processing file: $file\n";
    my $indexer = PodIndexer->new;
    $indexer->parse_from_file($fullname);
    $complete_index->{$fullname} =
      $indexer->index_as_html($fullname, [qw/head2 head3 head4/]);
}



sub process_index_pages {
    my $index = shift;

    my @file_index;

    foreach my $filename (sort keys %$index) {
        my $contents = $index->{$filename};

        my $name = $filename;
        $name =~ s|.*?/([^/]+)\.pod|$1|;

        push @file_index, [$name, $contents];
        print STDERR "Pushing $filename with $contents\n";
    }

    @file_index = sort { $a->[0] cmp $b->[0] } @file_index;

    my $template_vars = {index => \@file_index};

    my $template_file = File::Spec->catfile($o_dir, 'tools', '_index.tt');

    my $template = Text::Template->new(type   => 'FILE',
                                       source => $template_file);

    my $rendered_index = $template->fill_in(HASH => $template_vars);

    if (not defined $rendered_index) {
        return join ("\n",
                     ("X<begin header>",
                      "Indexing Failed: $Text::Template::ERROR",
                      "X<end header>",
                      "",
                     ));
    }
    return $rendered_index;
}
