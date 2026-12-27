use strict;
use warnings;
use Cwd qw(getcwd);
use File::Temp qw(tempdir);
use FindBin qw($Bin);
use Test::More;

my $script = "$Bin/../search_replace.pl";
my $cwd = getcwd();
my $dir = tempdir(CLEANUP => 1);
chdir $dir or die $!;
mkdir 'a folder' or die $!;
my $file = 'a folder/testMeFirst.html';

sub run_case {
    my ($before, $after, $description, @args) = @_;
    open my $out, '>', $file or die $!;
    print {$out} $before;
    close $out or die $!;

    open my $run, '-|', $^X, $script, @args or die $!;
    local $/;
    my $report = <$run>;
    ok(close($run), "$description exits successfully");
    like($report, qr/1 file\(s\) updated/, "$description counts files");
    open my $in, '<', $file or die $!;
    is(scalar <$in>, $after, $description);
}

run_case('mispeled word', 'misspelled word', 'no-argument example');
run_case('a.b axb a.b', 'ok axb ok', 'literal dot and repeated matches', 'a.b', 'ok');
run_case('C++ [x] C++', 'C++ C++', 'empty replacement', '[x] ', '');
run_case('a+b[$]@c', 'cost $1 @home \\path', 'literal punctuation',
         'a+b[$]@c', 'cost $1 @home \\path');
run_case('a/b\\c (a/b)', 'x (a/b)', 'slashes and backslashes', 'a/b\\c', 'x');

chdir $cwd or die $!;
done_testing();
