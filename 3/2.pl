#!/usr/bin/perl -w

use v5.36;
use strict;
use warnings;
    

$/ = '';

my $expected = 0;

while (<>) {
    chomp;
    $expected = $1 and next if /(\d+)/;
    
    my %grid = ();
    
    my $count = 0;
    Grid::visit($_, sub {
        my ($x, $y) = @_;

        $grid{$x}{$y}++;
        
        
        return unless $x > 0 && $y > 0;
        my $square_max_size = $y;
        for (my $size = $square_max_size; $size > 0; $size--) {
            for (my $rot = 0; $rot < $size; $rot++) {
                if ($grid{$x - $size+$rot+$rot}{$y - $size} && 
                    $grid{$x-$size+$rot}{$y-$rot} && 
                    $grid{$x+$rot}{$y - $size+ $rot}) {
                    $count++;
                }
            }
            
        }
        
    });

    say;
    if ($count == $expected) {
        say "ok $count == $expected\n";
    } else {
        say "not ok $count != $expected\n";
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