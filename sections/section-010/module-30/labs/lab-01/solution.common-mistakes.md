---
title: Common Mistakes
order: 1
summary: The mistakes that keep a check red in this lab, and how to fix each one.
---

# Common Mistakes

Each mistake below keeps one check red. The fix is one command.

## numeric-option.txt is empty

`echo -n` treats `-n` as its own option and prints nothing. Write the long form instead: `echo --numeric-sort > numeric-option.txt`.

## sorted-weights.txt starts with 120

`sort` without `-n` compares characters, not numbers. Run `sort -n -r cargo-weights.txt > sorted-weights.txt`; `>` replaces the old file.

## sorted-weights.txt starts with 7

`-n` alone sorts from small to large. Add `-r` to reverse the order.

## apropos says "nothing appropriate"

Check the spelling and the quotes: `apropos "last part"`. If `apropos` finds nothing for any word, the manual index is missing; `sudo mandb` builds it.

## help says "no help topics match"

`help` knows only the built-ins of `bash`, such as `cd`. For a program such as `sort`, use `sort --help` or `man sort`.
