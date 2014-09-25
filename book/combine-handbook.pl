#!/usr/bin/env perl
# combine all .md files as listed in a table of contents
use v5.14;
use autodie;

sub crossref {
    my $target = shift;
    my $text   = shift // $target;

    if ($target !~ qr{^https?://}) {
        $target =~ s/ /-/g;
        $target = "#".lc($target);
    }

    return "[$text]($target)";
}

while (<>) {
    last if /^\s*---+\s*$/;
    next unless /^(\s*)\*\s*(.+)$/;
    my ($depth, $section) = ($1,$2);

    $depth =~ s/    /#/g;
    my $format = "\n#$depth %s\n\n";

    if ( $section !~ /\[\[([^|]*\|)?(.+)\]\]/ ) {
        printf $format, $section;
    } else {
        printf($format, ($section = $2));

        my ($file) = grep { -e $_ } map { $_ =~ s/ /-/g; "../$_.md"} 
                     ucfirst($section), lcfirst($section);
        if (-e $file) {
            my $markdown = do { open my $fh, '<', $file; join '', <$fh> };

            $markdown =~ s/\[\[(([^|\]]+)\|)?([^\]]+)\]\]/crossref($3,$2)/gem;
            $markdown =~ s/^(####+.+)/$1 {.unnumbered}/gm;

            say $markdown;
        } else {
            warn "file not found: $section\n";
            next;
        }
    }
}
