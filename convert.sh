#!/bin/sh

for file in *.sfd; do
  fontforge -lang=ff -c 'Open($1); Generate($2); Generate($3)' \
    "$file" "${file%.sfd}.ttf" "${file%.sfd}.woff2"
done
