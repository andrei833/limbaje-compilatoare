from dataclasses import dataclass

from L7.grammar import EOF, EPSILON, Production


class GrammarConflict(ValueError):
    pass


class ParseError(ValueError):
    pass


@dataclass
class Node:
    index: int
    symbol: str
    father: int = -1
    sibling: int = -1


@dataclass
class ParseResult:
    productions: list[Production]
    nodes: list[Node]


class LL1Parser:
    def __init__(self, grammar):
        self.grammar = grammar
        self.first = {terminal: {terminal} for terminal in grammar.terminals}
        self.first.update({symbol: set() for symbol in grammar.nonterminals})
        self.follow = {symbol: set() for symbol in grammar.nonterminals}
        self.follow[grammar.start].add(EOF)
        self.compute_first()
        self.compute_follow()
        self.table = self.build_table()

    def first_of(self, symbols):
        result = set()
        for symbol in symbols:
            result.update(self.first[symbol] - {EPSILON})
            if EPSILON not in self.first[symbol]:
                return result
        result.add(EPSILON)
        return result

    def compute_first(self):
        changed = True
        while changed:
            changed = False
            for rule in self.grammar.productions:
                target = self.first[rule.lhs]
                additions = self.first_of(rule.rhs) - target
                target.update(additions)
                changed |= bool(additions)

    def compute_follow(self):
        changed = True
        while changed:
            changed = False
            for rule in self.grammar.productions:
                for i, symbol in enumerate(rule.rhs):
                    if symbol not in self.follow:
                        continue
                    suffix_first = self.first_of(rule.rhs[i + 1:])
                    additions = suffix_first - {EPSILON}
                    if EPSILON in suffix_first:
                        additions.update(self.follow[rule.lhs])
                    target = self.follow[symbol]
                    changed |= bool(additions - target)
                    target.update(additions)

    def build_table(self):
        table = {}
        for rule in self.grammar.productions:
            lookaheads = self.first_of(rule.rhs)
            if EPSILON in lookaheads:
                lookaheads.remove(EPSILON)
                lookaheads.update(self.follow[rule.lhs])
            for token in sorted(lookaheads):
                key = (rule.lhs, token)
                if key in table:
                    raise GrammarConflict(
                        f"LL(1) conflict at {key}: rules {table[key].index} and {rule.index}"
                    )
                table[key] = rule
        return table

    def parse(self, tokens):
        source = tuple(tokens)
        if EOF in source:
            raise ParseError(f"{EOF!r} is reserved for end of input")
        source += (EOF,)
        root = Node(1, self.grammar.start)
        nodes = [root]
        applied = []
        stack = [(EOF, -1), (root.symbol, root.index)]
        position = 0
        while stack:
            symbol, index = stack.pop()
            lookahead = source[position]
            if symbol not in self.grammar.nonterminals:
                if symbol != lookahead:
                    raise ParseError(
                        f"Token {position + 1}: expected {symbol!r}, got {lookahead!r}"
                    )
                position += 1
                continue
            rule = self.table.get((symbol, lookahead))
            if rule is None:
                expected = sorted(token for lhs, token in self.table if lhs == symbol)
                raise ParseError(
                    f"Token {position + 1}: got {lookahead!r} while expanding {symbol}. "
                    f"Expected one of {expected}"
                )
            applied.append(rule)
            children = []
            for child_symbol in rule.rhs or (EPSILON,):
                child = Node(len(nodes) + 1, child_symbol, index)
                if children:
                    children[-1].sibling = child.index
                children.append(child)
                nodes.append(child)
            if rule.rhs:
                stack.extend((child.symbol, child.index) for child in reversed(children))
        return ParseResult(applied, nodes)
