#!/usr/bin/env perl

use strict;
use warnings;


use Term::VT102;
use IO::Pty::Easy;
use Term::Readkey;

ReadMode(4);
my $irssi = "/opt/stow/repo/irssi-debug/bin/irssi";
my @irssi_args = "--home=$ENV{HOME}/projects/tmp/test/irssi-debug";

my $vt = Term::VT102->new(cols => 80, rows => 24);
my $pty = IO::Pty::Easy->new;

$pty->spawn($irssi . " " . join ' ', @irssi_args);

while ($pty->is_active) {
    my $pty_out = $pty->read(0);
    $vt->process($pty_out);

    my $tty_in = ReadKey(-1);
    my $chars = $pty->write($tty_in, 0);
}
ReadMode(0);
$pty->close;
