"""Build and compare Lab 7's translated C parser and the Yacc baseline."""

import argparse
import csv
import json
import re
import subprocess
from collections.abc import Callable, Iterator, Sequence
from pathlib import Path
from statistics import median
from tempfile import TemporaryDirectory
from time import perf_counter

HERE = Path(__file__).resolve().parent
LAB = HERE.parent
CC = ["cc", "-std=c99", "-O2", "-Wall", "-Wextra", "-Werror", "-pedantic"]


Rule = tuple[str, tuple[str, ...]]
TraceNode = tuple[int, list["TraceNode"]]


def read_grammar(path: Path) -> list[Rule]:
    rules: list[Rule] = []
    for line in path.read_text().splitlines():
        if line.strip() and not line.lstrip().startswith("#"):
            lhs, rhs = line.split("->", 1)
            symbols = tuple(rhs.split())
            rules.append((lhs.strip(), () if symbols == ("epsilon",) else symbols))
    return rules


def generate_parser_sources(
    rules: Sequence[Rule], directory: Path, yacc_template: Path
) -> set[str]:
    nonterminals = list(dict.fromkeys(lhs for lhs, _ in rules))
    terminals = [
        "$",
        *sorted({symbol for _, rhs in rules for symbol in rhs} - set(nonterminals)),
    ]
    if len(terminals) > 64:
        raise ValueError("The C parser supports up to 64 terminals including EOF")
    names = terminals + nonterminals
    ids = {name: index for index, name in enumerate(names)}
    rows: list[str] = []
    for lhs, rhs in rules:
        children = ", ".join(str(ids[symbol]) for symbol in rhs) or "0"
        rows.append(f"    {{{ids[lhs]}, {len(rhs)}, {{{children}}}}},")
    declarations = ", ".join(map(json.dumps, names))
    maximum = max(len(rhs) for _, rhs in rules)
    _ = (directory / "grammar.h").write_text(f"""#ifndef LAB8_GRAMMAR_H
#define LAB8_GRAMMAR_H
#include <stdio.h>
#include <string.h>

enum {{ TERMINALS = {len(terminals)}, SYMBOLS = {len(names)}, RULES = {len(rules)} }};
static const char *const names[SYMBOLS] = {{{declarations}}};

#ifndef LAB8_YACC
static const struct rule {{
    int lhs;
    size_t count;
    int rhs[{maximum}];
}} rules[RULES] = {{
{chr(10).join(rows)}
}};
#endif

static int read_token(FILE *input)
{{
    static int pif = -1;
    char word[256];
    if (pif < 0) {{
        if (!fgets(word, sizeof word, input))
            return ferror(input) ? -1 : 0;
        word[strcspn(word, "\\r\\n")] = '\\0';
        pif = strcmp(word, "Token,ST Reference") == 0;
        if (!pif)
            rewind(input);
    }}
    if (pif) {{
        if (!fgets(word, sizeof word, input))
            return ferror(input) ? -1 : 0;
        if (!strchr(word, '\\n') && !feof(input))
            return -1;
        if (strncmp(word, "\\",\\",", 4) == 0) {{
            word[0] = ',';
            word[1] = '\\0';
        }} else {{
            char *separator = strchr(word, ',');
            if (!separator)
                return -1;
            *separator = '\\0';
        }}
    }} else if (fscanf(input, "%255s", word) != 1) {{
        return ferror(input) ? -1 : 0;
    }}
    for (int i = 1; i < TERMINALS; ++i)
        if (strcmp(word, names[i]) == 0)
            return i;
    return -1;
}}
#endif
""")
    yacc_symbols = {name: f"T_{i}" for i, name in enumerate(terminals) if i}
    yacc_symbols.update({name: name[1:-1] for name in nonterminals})
    grammar = [
        f"%token {yacc_symbols[name]} {257 + i}"
        for i, name in enumerate(terminals)
        if i
    ]
    grammar.extend([f"%start {yacc_symbols[rules[0][0]]}", "%%"])
    for i, (lhs, rhs) in enumerate(rules, 1):
        body = " ".join(yacc_symbols[symbol] for symbol in rhs) or "/* empty */"
        grammar.append(f"{yacc_symbols[lhs]}: {body} {{ record({i}); }} ;")
    grammar.append("%%")
    _ = (directory / "parser.y").write_text(
        yacc_template.read_text().replace("@GRAMMAR@", "\n".join(grammar))
    )
    return set(terminals[1:])


TOKEN = re.compile(r"[A-Za-z0-9_]+|==|[=(){}\[\],:;]|[ \t\r\n]+|.", re.DOTALL)
IDENTIFIER = re.compile(r"[A-Za-z][A-Za-z0-9_]*")


def scan_dsl(source: str, terminals: set[str]) -> Iterator[tuple[str, str]]:
    for match in TOKEN.finditer(source):
        word = match[0]
        if word[0] in " \t\r\n":
            continue
        if word in terminals:
            yield word, word
        elif IDENTIFIER.fullmatch(word):
            yield "id", word
        else:
            line = source.count("\n", 0, match.start()) + 1
            raise ValueError(f"Lexical error on line {line}: {word!r}")


def write_pif(source: str, terminals: set[str], path: Path) -> None:
    symbols: dict[str, int] = {}
    def rows() -> Iterator[tuple[str, str]]:
        yield "Token", "ST Reference"
        for token, value in scan_dsl(source, terminals):
            index = symbols.setdefault(value, len(symbols)) if token == "id" else -1
            yield token, str((index, 0 if token == "id" else -1))

    with path.open("w", encoding="utf-8", newline="") as stream:
        csv.writer(stream, lineterminator="\n").writerows(rows())


def run(
    args: Sequence[str | Path], cwd: Path, capture: bool = False, check: bool = True
) -> subprocess.CompletedProcess[bytes]:
    return subprocess.run(
        args,
        cwd=cwd,
        stdout=subprocess.PIPE if capture else subprocess.DEVNULL,
        stderr=subprocess.PIPE if capture else None,
        check=check,
    )


def measure(action: Callable[[], object], trials: int) -> float:
    times: list[float] = []
    for _ in range(trials):
        start = perf_counter()
        _ = action()
        times.append((perf_counter() - start) * 1000)
    return median(times)


def normalize_reductions(output: bytes, rules: Sequence[Rule]) -> list[int]:
    """Recover a preorder rule sequence from Yacc's bottom-up reductions."""
    nonterminals = {lhs for lhs, _ in rules}
    arities = [sum(symbol in nonterminals for symbol in rhs) for _, rhs in rules]
    stack: list[TraceNode] = []
    for number in map(int, output.split()):
        count = arities[number - 1]
        children = stack[-count:] if count else []
        if count:
            del stack[-count:]
        stack.append((number, children))
    assert len(stack) == 1
    preorder: list[int] = []
    while stack:
        number, children = stack.pop()
        preorder.append(number)
        stack.extend(reversed(children))
    return preorder


def compare(build: Path, trials: int, inputs: list[Path]) -> None:
    rules = read_grammar(HERE / "mini-dsl.grammar")
    terminals = generate_parser_sources(rules, build, LAB / "original/parser.y.in")
    if (LAB / "genai/grammar.h").read_bytes() != (build / "grammar.h").read_bytes():
        raise ValueError(
            "The standalone GenAI header differs from the benchmark grammar"
        )
    genai = build / "genai-parser"
    yacc = build / "yacc-parser"
    pif = build / "input.pif"

    def compile_genai() -> None:
        _ = run([*CC, "-I", build, LAB / "genai/parser.c", "-o", genai], build)

    def compile_yacc_c() -> None:
        _ = run([*CC, "-DLAB8_YACC", "-DYYMAXDEPTH=200000", "y.tab.c", "-o", yacc], build)

    def build_yacc() -> None:
        _ = run(["yacc", "parser.y"], build)
        compile_yacc_c()

    def check_pif(path: Path, valid: bool = True) -> list[int]:
        first = run([genai, path], build, capture=True, check=False)
        second = run([yacc, path], build, capture=True, check=False)
        assert first.returncode == second.returncode == (0 if valid else 1)
        if not valid:
            assert (
                not first.stdout
                and not second.stdout
                and first.stderr
                and second.stderr
            )
            return []
        numbers = list(map(int, first.stdout.split()))
        assert numbers == normalize_reductions(second.stdout, rules)
        return numbers

    def check_source(source: str, valid: bool = True) -> list[int]:
        write_pif(source, terminals, pif)
        return check_pif(pif, valid)

    print(f"Median wall time across {trials} trials (ms)")
    genai_compile = measure(compile_genai, trials)
    yacc_build = measure(build_yacc, trials)
    yacc_compile = measure(compile_yacc_c, trials)
    print(f"C compilation and linking: GenAI C {genai_compile:.2f}, Yacc {yacc_compile:.2f}")
    print(f"Yacc build including parser generation: {yacc_build:.2f}")
    if not inputs:
        sample = (HERE / "inputs/sample.dsl").read_text()
        assert check_source("process net;") == [1, 2, 5, 10, 33, 12, 4]
        print("PASS minimal Lab 7 production sequence")
        coverage = (
            sample
            + """
    if (status(net) == RUNNING) { start(net); }
    if (status(net) == STOPPED) { stop(net); }
    if (autostart(net) == true) { disable(net); }
    """
        )
        assert set(check_source(coverage)) == set(range(1, len(rules) + 1))
        print("PASS all Lab 7 grammar rules")
        for invalid in (
            "",
            "process net",
            "group g = [net,];",
            "if (status(net) == ERROR) {}",
            "process net; }",
        ):
            _ = check_source(invalid, valid=False)
        print("PASS five syntax-error cases")
        try:
            write_pif("process @;", terminals, pif)
        except ValueError:
            print("PASS lexical rejection")
        else:
            raise AssertionError("Expected lexical rejection")

    statement_rules = {i for i, (lhs, _) in enumerate(rules, 1) if lhs == "<statement>"}
    timings: list[tuple[int, float, float]] = []
    expected = {
        HERE / "inputs/10k.txt": 10_000,
        HERE / "inputs/benchmark-50000.pif": 50_000,
        HERE / "inputs/benchmark-100000.pif": 100_000,
    }
    for path in inputs or expected:
        benchmark_rules = check_pif(path)
        statement_count = sum(number in statement_rules for number in benchmark_rules)
        if path in expected:
            assert statement_count == expected[path]
        print(f"PASS {path.name} ({statement_count:,} statements, matching normalized traces)")
        genai_time = measure(lambda path=path: run([genai, path], build), trials)
        yacc_time = measure(lambda path=path: run([yacc, path], build), trials)
        timings.append((statement_count, genai_time, yacc_time))

    print("Statements | GenAI C run | Yacc run")
    for statement_count, genai_time, yacc_time in timings:
        print(f"{statement_count:>10} | {genai_time:>11.2f} | {yacc_time:>8.2f}")
    for path in (
        LAB / "genai/parser.c",
        LAB / "original/parser.y.in",
        build / "parser.y",
        build / "y.tab.c",
        build / "grammar.h",
    ):
        print(f"{len(path.read_text().splitlines()):>6} LOC  {path.name}")


class Options(argparse.Namespace):
    trials: int = 5
    pif: list[Path] | None = None
    generate_pifs: bool = False


if __name__ == "__main__":
    cli = argparse.ArgumentParser(description=__doc__)
    _ = cli.add_argument("--trials", type=int, default=Options.trials)
    _ = cli.add_argument("--pif", nargs="+", type=Path, help="Compare existing Lab 7 PIF files")
    _ = cli.add_argument("--generate-pifs", action="store_true", help="Export saved DSL inputs to PIF")
    args = cli.parse_args(namespace=Options())
    if args.trials < 1:
        cli.error("--trials must be positive")
    with TemporaryDirectory(prefix="lab8-") as directory:
        build = Path(directory)
        if args.generate_pifs:
            rules = read_grammar(HERE / "mini-dsl.grammar")
            terminals = generate_parser_sources(rules, build, LAB / "original/parser.y.in")
            for source in sorted((HERE / "inputs").glob("*.dsl")):
                destination = (
                    source.with_name("10k.txt")
                    if source.stem == "benchmark-10000"
                    else source.with_suffix(".pif")
                )
                write_pif(source.read_text(), terminals, destination)
                print(destination)
        else:
            compare(build, args.trials, [path.resolve() for path in args.pif or []])
