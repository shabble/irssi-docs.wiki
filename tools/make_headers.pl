#!/usr/bin/env perl

use strict;
use warnings;

use Text::Template;

use File::Find;
use File::Spec;

my $dir = $ARGV[0] // File::Spec->catfile($ENV{HOME}, qw/projects irssi-docs.wiki/);

File::Find::find(\&process_file, ($dir));

sub process_file {
    my $file     = $_;
    my $dir      = $File::Find::dir;
    my $fullname = $File::Find::name;

    # ignore ourselves
    return if $dir =~ m/tools$/;

    print "Going to process: $file\n";

}
