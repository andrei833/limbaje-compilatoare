# Read the hand-written Yacc template, then the CFG.
function error(message) {
    print FILENAME ":" FNR ": " message > "/dev/stderr"
    failed = 1
    exit 1
}
function quote(text) {
    gsub(/["\\]/, "\\\\&", text)
    return "\"" text "\""
}
BEGIN {
    names = "ID PROCESS DEPENDS_ON GROUP START STOP ENABLE DISABLE IF ELSE FOR IN STATUS AUTOSTART RUNNING STOPPED ERROR TRUE FALSE EQ ASSIGN LPAREN RPAREN LBRACE RBRACE LBRACKET RBRACKET COMMA COLON SEMI"
    literals = "id 'process' 'depends_on' 'group' 'start' 'stop' 'enable' 'disable' 'if' 'else' 'for' 'in' 'status' 'autostart' 'RUNNING' 'STOPPED' 'ERROR' 'true' 'false' '==' '=' '(' ')' '{' '}' '[' ']' ',' ':' ';'"
    n = split(names, tokens, " ")
    split(literals, words, " ")
    for (i = 1; i <= n; ++i)
        terminal[words[i]] = tokens[i]
}
NR == FNR {
    if ($0 == "%%") {
        ++section
        next
    }
    if (!section && $0 !~ /^%start/)
        print
    if (section == 2)
        footer = footer $0 "\n"
    next
}
/^[[:space:]]*$/ { next }
{
    sub(/\r$/, "")
    if ($0 !~ /^[a-z_][a-z_0-9]* ::= .+$/)
        error("expected name ::= production")
    split($0, sides, " ::= ")
    lhs = sides[1]
    ++count;
    if (count == 1)
        print "%start " lhs "\n\n%%"
    rule = lhs " :"
    n = split(sides[2], rhs, " ")
    if (sides[2] != "epsilon") {
        for (i = 1; i <= n; ++i) {
            symbol = rhs[i]
            if (symbol in terminal)
                rule = rule " " terminal[symbol]
            else if (symbol ~ /^[a-z_][a-z_0-9]*$/)
                rule = rule " " symbol
            else
                error("unknown symbol " symbol)
        }
    }
    print rule " { record(" count "); } ;"
    rules[count] = lhs " -> " sides[2]
}
END {
    if (failed)
        exit 1
    if (!count)
        error("grammar has no productions")
    print "%%"
    n = split(footer, lines, "\n")
    for (i = 1; i < n; ++i) {
        print lines[i]
        if (lines[i] == "static const char *const rules[] = {") {
            for (j = 1; j <= count; ++j)
                print "    " quote(rules[j]) ","
            while (i + 1 < n && lines[i + 1] != "};")
                ++i
        }
    }
}
