from dataclasses import dataclass
from pathlib import Path
import re


EPSILON = "epsilon"
EOF = "$"
NONTERMINAL = re.compile(r"<[^<>\s]+>")


@dataclass(frozen=True)
class Production:
    index: int
    lhs: str
    rhs: tuple[str, ...]


class Grammar:
    def __init__(self, productions):
        self.productions = tuple(productions)
        self.start = self.productions[0].lhs
        self.nonterminals = {rule.lhs for rule in self.productions}
        self.terminals = {
            symbol for rule in self.productions for symbol in rule.rhs
            if symbol not in self.nonterminals
        }

    @classmethod
    def read(cls, path):
        productions = []
        for number, line in enumerate(Path(path).read_text(encoding="utf-8").splitlines(), 1):
            if not line.strip() or line.lstrip().startswith("#"):
                continue
            lhs, arrow, body = line.partition("->")
            lhs = lhs.strip()
            rhs = tuple(body.split())
            if not arrow or not NONTERMINAL.fullmatch(lhs) or not rhs:
                raise ValueError(f"{path}:{number}: expected <nonterminal> -> symbols")
            if rhs == (EPSILON,):
                rhs = ()
            if EPSILON in rhs or EOF in rhs:
                raise ValueError(f"{path}:{number}: invalid use of a reserved symbol")
            productions.append(Production(len(productions) + 1, lhs, rhs))
        if not productions:
            raise ValueError(f"{path}: empty grammar")
        grammar = cls(productions)
        undefined = {token for token in grammar.terminals if NONTERMINAL.fullmatch(token)}
        if undefined:
            raise ValueError(f"Undefined nonterminals: {', '.join(sorted(undefined))}")
        return grammar
