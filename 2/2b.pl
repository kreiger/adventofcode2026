#!/usr/bin/perl -w

use v5.36;
use warnings;
use strict;

while (<>) {
    chomp;
    s/\s*\d+//;
    my $program = $_;
    tr/roygbv/012345/;
    
    my @instr = sort { ($b || 6) <=> ($a || 6) } split '';
    say "$program @instr";

    my $sum = 0;
    my $pos = 0;
    for my $nextpos (@instr) {
        my $travel = ($nextpos - $pos) % 6 || 6;
        $sum += $travel;
        $pos = $nextpos;
    }
    say "$program $sum";
}
