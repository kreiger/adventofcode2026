#!/usr/bin/perl -w

use v5.36;
use strict;
use warnings;
use List::Util 'min';
    

$/ = '';

my $expected = 0;

while (<>) {

    $expected = $1 and next if /(\d+)/;
    
    my %grid = ();
    
    my $count = 0;
    Grid::visit($_, sub {
        my ($x, $y) = @_;

        $grid{$x}{$y}++;
        
        
        return unless $x > 0 && $y > 0;
        my $square_max_size = min($x, $y);
        for (my $size = $square_max_size; $size > 0; $size--) {
            if ($grid{$x-$size}{$y-$size} && $grid{$x-$size}{$y} && $grid{$x}{$y-$size}) {
                $count++;
            }
            
        }
        
    });
    
    say $_;
    if ($count == $expected) {
        say "ok $count == $expected";
    } else {
        say "not ok $count != $expected";
    } 
    
}

sub nsort { sort { $a <=> $b } @_ }

package Grid;

sub visit {
    my $input = shift;
    my $visitor = shift;
    
    my @lines = split "\n", $input;
    my $y = 0;
    for my $line (@lines) {
        my $x = 0;
        my @cells = split '', $line;
        for my $cell (@cells) {
            next if $cell eq '.';
            $visitor->($x, $y);
        } continue {
            $x++;
        }
    } continue {
        $y++;
    }    
    
}