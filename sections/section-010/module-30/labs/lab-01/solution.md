# Find A Sort Option In The Built-In Help — Solution

You solve this lab with the short help and the manual pages of `sort`, and with `apropos`. Keep `astrona submit --watch` running in a second terminal: it grades the lab again and again while you work and records nothing. Each check passes as you finish its task.

## Step 1: look at the starting state

Start `bash`, move into the workspace and print the file:

```sh
bash
cd ~/help-148-010-03-01
cat cargo-weights.txt
```

```text
120 water tanks
9 spare gloves
1500 fuel cells
45 food boxes
300 oxygen tanks
7 star charts
```

Try `sort` without options to see the problem:

```sh
sort cargo-weights.txt
```

```text
120 water tanks
1500 fuel cells
300 oxygen tanks
45 food boxes
7 star charts
9 spare gloves
```

`sort` compares the lines character by character, so `1500` comes before `300` because `1` comes before `3`. It does not read the numbers as numbers.

## Step 2: find the numeric option (check `numeric-option`)

Search the short help of `sort` for the word `numeric`:

```sh
sort --help | grep numeric
```

```text
  -g, --general-numeric-sort  compare according to general numerical value
  -h, --human-numeric-sort    compare human readable numbers (e.g., 2K 1G)
  -n, --numeric-sort          compare according to string numerical value
                                general-numeric -g, human-numeric -h, month -M,
                                numeric -n, random -R, version -V
```

`-n` (long form `--numeric-sort`) compares the numbers at the start of the lines. `man sort` and a search for `/numeric` show the same line. Save the long form, because `echo` would read the short form `-n` as its own option and print nothing:

```sh
echo --numeric-sort > numeric-option.txt
cat numeric-option.txt
```

```text
--numeric-sort
```

## Step 3: sort the weights, heaviest first (check `sorted-weights`)

`-n` sorts from small to large. The short help also lists `-r, --reverse`, which reverses the order. Use both, and send the output into the new file:

```sh
sort -n -r cargo-weights.txt > sorted-weights.txt
cat sorted-weights.txt
```

```text
1500 fuel cells
300 oxygen tanks
120 water tanks
45 food boxes
9 spare gloves
7 star charts
```

`sort` writes a new list and never changes `cargo-weights.txt`.

## Step 4: find the command by its description (check `command-name`)

You do not know the name of the command, only what it does. `apropos` searches the one-line descriptions of all manual pages:

```sh
apropos "last part"
```

```text
tail (1)             - output the last part of files
```

Save the name:

```sh
echo tail > command-name.txt
```

## Step 5: submit

When `astrona submit --watch` shows every check passing, stop it with Ctrl+C and run `astrona submit`. This grades the lab for real, ends the attempt and removes the lab. To clean up on your own machine, remove the answer files with `rm`.

## Common pitfalls

> [!WARNING]
> - `echo -n > numeric-option.txt` writes an empty file, because `-n` is an option of `echo` (no newline). Save `--numeric-sort`, or open the file in `nano` and type `-n`.
> - `sort -r` alone reverses the character order, not the number order. You need `-n` and `-r` together.
> - `apropos "last part"` needs the quotes. Without them, `apropos` searches for `last` and `part` separately and prints a long list.
