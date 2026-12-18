#!/bin/zsh

for file in *.md; do
  [[ -f "$file" ]] || continue

  # Backup original
  cp -p "$file" "$file.bak" || { echo "Backup failed: $file" >&2; continue; }

  # Rewrite from backup into original (in-place effect)
  perl -ne '
    if (/^(\s*)image:\s*(.*)$/) {
      my ($indent, $rest) = ($1, $2);

      my $png = $rest;
      $png =~ s/\.svg\b/.png/g;

      print "${indent}image: $png\n";
      print "${indent}svgimage: $rest\n";
    } else {
      print;
    }
  ' "$file.bak" > "$file" || { echo "Rewrite failed: $file" >&2; mv -f "$file.bak" "$file"; }
done
