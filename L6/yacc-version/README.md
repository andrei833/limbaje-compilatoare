# Lab 6 Requirement 2 with Yacc

Pass the grammar and PIF CSV as separate inputs.

```sh
./run-parser grammar.txt minimal-pif.csv
```

Each line of `grammar.txt` defines one production, for example
`program ::= statements`. Productions are numbered by file order in the output.
Put the start symbol on the left of the first rule. Use `epsilon` for an empty
production. Terminals use the spellings shown in the supplied grammar.

The script translates the grammar to Yacc format, runs Yacc, and builds the
parser with `main.c` in a temporary directory. `main.c` reads the CSV and
supplies its tokens to the generated parser. The minimal example prints
`31 11 9 4 2 1`.

Run with your existing PIF from this folder.

```sh
./run-parser grammar.txt ../output/pif.csv
```

To build the bundled Yacc grammar directly and reuse the executable across
multiple PIF files, run:

```sh
yacc -d parser.y
cc -std=c99 -Wall -Wextra -o dsl-parser y.tab.c main.c
./dsl-parser --pif minimal-pif.csv
```
