#!/usr/bin/perl -w

use v5.36;
use warnings;
use strict;

my %seen = ();

while (<>) {
    chomp;
    $seen{$_}++;
}

my @head = sort { $seen{$a} <=> $seen{$b} } keys %seen;

say $head[0] * $head[1] * $head[2];
