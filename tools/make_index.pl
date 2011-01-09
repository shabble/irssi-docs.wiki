#!/usr/bin/env perl

use strict;
use warnings;

use lib qw(tools/lib lib);
use PodIndexer;
use File::Spec;

my $pi = PodIndexer->new;
my $file = $ARGV[0] // File::Spec->catfile($ENV{HOME},
                                           qw/projects irssi-docs.wiki Irssi.pod/);

$pi->parse_from_file($file);

$pi->index_as_html();


