#!/usr/bin/env perl

# File name: search_replace.pl
# Perl Script to Find and Replace Text Across Multiple Files and Sub Directories
# By Joel Rader echophotographic@gmail.com

use warnings;
use strict;
use diagnostics;

# Pass two literal strings or edit the example values below.
die "Usage: $0 [SEARCH REPLACEMENT]\n" if @ARGV && @ARGV != 2;
my ($replace, $replace_with) = @ARGV ? @ARGV : ('mispeled word', 'misspelled word');
die "Search text cannot be empty.\n" unless length $replace;

# Change the name pattern to select other files, e.g. "*.html".
my $command = 'find . -type f -name "testMeFirst.html" -print0';
my @output = split /\0/, `$command`;
my $count = 0;

foreach my $file (@output)
{
	open(my $in, '<', $file) or die "Can't open $file: $!\n";
	my $lines = do { local $/; <$in> };
	close($in) or die "Can't close $file: $!\n";

	if ($lines =~ s/\Q$replace\E/$replace_with/g)
	{
		open(my $out, '>', $file) or die "Can't open $file: $!\n";
		print {$out} $lines or die "Can't write $file: $!\n";
		close($out) or die "Can't close $file: $!\n";
		$count += 1;
		print "$file\n";
	}
}

print "$count file(s) updated.\n";
