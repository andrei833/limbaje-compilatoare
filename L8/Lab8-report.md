# Lab 8 · Lab 7 parser in C

Individual report

## R1 · Using GenAI

I used Codex to translate Lab 7's LL(1) algorithm from Python to C. The C parser computes FIRST and FOLLOW, builds the predictive table, and records the productions and parse tree. Both implementations in this lab use the same copy of Lab 7's Mini-DSL grammar. Both parsers read Lab 7 token-first PIF CSV files. The first column holds the grammar token and the second holds its symbol-table reference.

Reconstructed prompts based on the implementation:

1. “Use Lab 7's `ll1.py` and `g2.txt` as the reference. Translate FIRST and FOLLOW computation, LL(1) table construction, and stack-based parsing into C99. Preserve the production numbers and the father and right-sibling links, including epsilon nodes. Check the C output against the Python parser on the same tokens.”
2. “Generate a Yacc parser from the same grammar and feed both parsers the same token file. Yacc records reductions bottom-up, while LL(1) records expansions top-down. Reconstruct the tree from Yacc's reductions and visit parents before children, left to right. Compare the resulting rule sequences and check that both parsers reject invalid input.”
3. “Benchmark saved DSL programs with 10,000, 50,000, and 100,000 statements. Include declarations, groups, commands, conditions, and loops, and count statements inside blocks. Compile both parsers with the same C flags. Report median build and run times over five trials and record physical source line counts. Keep token preparation and trace normalization outside the runtime measurement.”
4. “Check both C parsers with `-Wall -Wextra -Werror -pedantic` and run Zed's BasedPyright and Ruff checks on `compare.py`. Fix any reported warnings while preserving the parser output, then rerun the comparison on all three input sizes.”

## R2 · Validation and bug report

Both parsers compiled with strict C99 warnings. The tests cover all 33 rules, five syntax errors, and an illegal character. I also compared the C trace and every tree row against the original Lab 7 Python parser on the minimal and sample inputs.

## R3 · Comparison with Yacc

### 1. Syntactic comparison

The GenAI C parser uses **table-driven LL(1) predictive parsing**, the same algorithm as Lab 7. It computes FIRST and FOLLOW and uses an explicit stack and one lookahead token to choose a production. Yacc generates an **LALR(1) shift-reduce parser** from the same grammar. It shifts tokens onto a stack and reduces matching symbols to grammar constructs.

### 2. Behavioral comparison

Both accepted the same valid programs and rejected the same invalid examples without printing a complete trace. Their normalized traces matched at all three benchmark sizes. Error messages differ.

For `process net;`, LL(1) prints the rules in top-down expansion order (`1 2 5 10 33 12 4`). Yacc prints them in bottom-up reduction order (`33 12 10 5 4 2 1`). The Python runner reconstructs the tree from Yacc's reductions and visits it in preorder, meaning it visits a parent before its children from left to right. The sequences match after this step.

### 3. Compilation and execution time

Median of five runs with `cc -O2`. The Yacc build includes parser generation and sets `YYMAXDEPTH=200000` for the right-recursive statement list. Execution includes reading the same PIF file and writing the trace. Lexing and normalization happen separately.

| Build measurement | Median time (ms) |
| --- | ---: |
| GenAI C compilation and linking | 115.78 |
| Yacc C compilation and linking | 108.63 |
| Full Yacc build, including parser generation | 135.22 |

| Statements | GenAI C run (ms) | Yacc run (ms) |
| ---: | ---: | ---: |
| 10,000 | 11.67 | 12.33 |
| 50,000 | 51.29 | 44.41 |
| 100,000 | 92.00 | 85.61 |

The runner reads the saved PIF CSV files directly, including [10k.txt](comparison/inputs/10k.txt). The corresponding `.dsl` sources contain process declarations, dependency lists, groups, commands, conditions and loops. The runner verifies each statement count, including statements inside blocks. [10,000 statements](comparison/inputs/benchmark-10000.dsl), [50,000 statements](comparison/inputs/benchmark-50000.dsl), [100,000 statements](comparison/inputs/benchmark-100000.dsl).

### 4. Code size (LOC)

The GenAI parser is 200 physical lines. The Yacc template is 67 lines, the expanded grammar is 132, and generated C is 1,707. Both builds use the same 85-line generated header.
