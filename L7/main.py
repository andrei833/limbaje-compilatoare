import argparse
import sys
from pathlib import Path

sys.path.append(str(Path(__file__).resolve().parents[1]))

from L7.grammar import Grammar
from L7.ll1 import LL1Parser
from L7.pif import normalize_row, pif_tokens

try:
    from L7 import lexer as source_lexer
except ModuleNotFoundError as error:
    if error.name != "ply":
        raise
    source_lexer = None


def sequence_tokens(path, terminals):
    tokens = path.read_text(encoding="utf-8").split()
    if len(tokens) == 1 and all(len(token) == 1 for token in terminals):
        return list(tokens[0])
    return tokens


def scan_source(path):
    if source_lexer is None:
        raise ValueError("Source scanning requires PLY. Install L7/requirements.txt.")

    try:
        scanner = source_lexer.create_lexer(path.read_text(encoding="utf-8"))
        while scanner.token() is not None:
            pass
    except source_lexer.AnalysisError as error:
        raise ValueError(str(error)) from error
    return [normalize_row(row, True, line) for line, row in enumerate(scanner.rows, 2)]


def report(parser, tokens, result, show_sets):
    lines = []
    if show_sets:
        for label, sets in (("FIRST", parser.first), ("FOLLOW", parser.follow)):
            for symbol in sorted(parser.grammar.nonterminals):
                lines.append(f"{label}({symbol}) = {{ {', '.join(sorted(sets[symbol]))} }}")
        lines.append(f"LL(1) table: {len(parser.table)} entries, no conflicts")
        for (symbol, token), production in sorted(parser.table.items()):
            lines.append(f"  M[{symbol}, {token}] = {production.index}")
    lines.extend([
        f"Input: {' '.join(tokens)}",
        "Accepted",
        "Productions: " + ", ".join(str(rule.index) for rule in result.productions),
        "",
        "Index | Symbol                   | Father | Right Sibling",
    ])
    for node in result.nodes:
        lines.append(f"{node.index:5} | {node.symbol:24} | {node.father:6} | {node.sibling:13}")
    return "\n".join(lines) + "\n"


def main():
    cli = argparse.ArgumentParser(description="Build an LL(1) table and parse an input.")
    cli.add_argument("grammar", type=Path)
    inputs = cli.add_mutually_exclusive_group(required=True)
    inputs.add_argument("--sequence", type=Path)
    inputs.add_argument("--pif", type=Path)
    inputs.add_argument("--source", type=Path, help="scan a Mini-DSL source file before parsing")
    cli.add_argument("--sets", action="store_true", help="show FIRST, FOLLOW, and table entries")
    cli.add_argument("--output", type=Path, help="write the report to this file")
    args = cli.parse_args()
    try:
        grammar = Grammar.read(args.grammar)
        parser = LL1Parser(grammar)
        if args.source is not None:
            tokens = scan_source(args.source)
        elif args.pif is not None:
            tokens = pif_tokens(args.pif)
        else:
            tokens = sequence_tokens(args.sequence, grammar.terminals)
        result = parser.parse(tokens)
        output = report(parser, tokens, result, args.sets)
        if args.output is None:
            print(output, end="")
        else:
            args.output.write_text(output, encoding="utf-8")
    except (OSError, ValueError) as error:
        print(error, file=sys.stderr)
        return 1
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
