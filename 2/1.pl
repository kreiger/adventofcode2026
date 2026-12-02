#!/usr/bin/perl -w

use v5.36;
use warnings;
use strict;

while (<>) {
    chomp;
    s/\s*\d+//;
    my $program = $_;
    tr/roygbv/012345/;

    my $sum = 0;
    my $pos = 0;
    for my $nextpos (split '') {
        my $travel = ($nextpos - $pos) % 6 || 6;
        $sum += $travel;
        $pos = $nextpos;
    }
    say "$program $sum";
}

