import csv
from pathlib import Path


SCANNER_HEADER = ["ST Index (bucket, index)", "Token / Category", "Value"]


def normalize_row(row, scanner_format, line):
    if scanner_format:
        if len(row) != 3:
            raise ValueError(f"PIF line {line}: expected scanner reference, category and value")
        _, category, value = row
        token = value if category == "CONSTANT" else category
    else:
        token = row[0]
    token = token.strip()
    if not token:
        raise ValueError(f"PIF line {line}: missing token")
    return "id" if token == "IDENTIFIER" else token


def pif_tokens(path):
    """Read token-first PIF CSV or the Lab 5/6 scanner CSV."""
    with Path(path).open(encoding="utf-8-sig", newline="") as source:
        rows = csv.reader(source)
        header = next(rows, None)
        if header is None:
            return []
        scanner_format = header == SCANNER_HEADER
        tokens = []
        if not scanner_format and header[0:1] != ["Token"]:
            if header:
                tokens.append(normalize_row(header, False, 1))
        for row in rows:
            if row:
                tokens.append(normalize_row(row, scanner_format, rows.line_num))
        return tokens
