#!/usr/bin/perl -w

use v5.36;
use warnings;
use strict;

while (<>) {
    chomp;
    s/\s*\d+//;
    my $program = $_;
    tr/roygbv/012345/;

    my @instr = split '';
    my %instr = ();
    $instr{$_}++ for @instr;;

    my $sum = 0;
    my $pos = 0;
    for (@instr) {
        for (my $travel = 6; $travel > 0; $travel--) {
            my $nextpos = ($pos + $travel) % 6;
            if ($instr{$nextpos}) {
                $instr{$nextpos}--;
                $sum += $travel;
                $pos = $nextpos;
                last;
            }
        }
    }
    say "$program $sum";
}
