# Perl-Search-Replace

This script, and one liner, can be used to find and replace text in a single file or an entire website.

The script edits files in place. Try it on a copy first.

By default, the script looks for files named `testMeFirst.html` in the current
directory and its subdirectories. To select other files, change just the name
pattern in `$command`, for example to `"*.html"`. Keep `-print0` so file names
with spaces or newlines reach the script intact.

Pass the search text and replacement as two arguments. Both are literal strings.
Single quotes in a POSIX shell keep characters such as `$`, `*`, and `\` intact.

    perl search_replace.pl 'price[0] + tax' 'total: $5.00'
    perl search_replace.pl 'user@example.org' 'other@example.org'
    perl search_replace.pl 'remove this' ''

The last example deletes the matched text. An empty search string is rejected.
Without arguments the script runs the original spelling example. You can also
edit the two example values in the script.

    perl search_replace.pl

For a regular expression, use Perl's substitution operator directly. This
example runs on all HTML files in the current directory and its subdirectories.

    find . -type f -name '*.html' -exec perl -p -i -e 's/mispeled/misspelled/g' {} +

Be careful out there!
