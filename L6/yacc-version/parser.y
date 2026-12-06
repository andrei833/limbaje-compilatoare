%{
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include "pif.h"

int yylex(void);
void yyerror(const char *message);
static void record(int rule);
%}

%union { const char *text; }

%token <text> ID PROCESS DEPENDS_ON GROUP START STOP ENABLE DISABLE
%token <text> IF ELSE FOR IN STATUS AUTOSTART RUNNING STOPPED ERROR TRUE FALSE
%token <text> EQ ASSIGN LPAREN RPAREN LBRACE RBRACE LBRACKET RBRACKET COMMA COLON SEMI
%start program

%%
program
    : statements { record(1); }
    ;

statements
    : statement { record(2); }
    | statement statements { record(3); }
    ;

statement
    : process_dec { record(4); }
    | group_dec { record(5); }
    | command { record(6); }
    | conditional { record(7); }
    | loop { record(8); }
    ;

process_dec
    : PROCESS identifier process_body SEMI { record(9); }
    ;

process_body
    : LBRACE DEPENDS_ON COLON identifier_list RBRACE { record(10); }
    | /* empty */ { record(11); }
    ;

group_dec
    : GROUP identifier ASSIGN LBRACKET identifier_list RBRACKET SEMI { record(12); }
    ;

identifier_list
    : identifier { record(13); }
    | identifier COMMA identifier_list { record(14); }
    ;

command
    : action LPAREN identifier RPAREN SEMI { record(15); }
    ;

action
    : START { record(16); }
    | STOP { record(17); }
    | ENABLE { record(18); }
    | DISABLE { record(19); }
    ;

conditional
    : IF LPAREN condition RPAREN LBRACE statements RBRACE else_clause { record(20); }
    ;

else_clause
    : ELSE LBRACE statements RBRACE { record(21); }
    | /* empty */ { record(22); }
    ;

loop
    : FOR LPAREN identifier IN identifier RPAREN LBRACE statements RBRACE { record(23); }
    ;

condition
    : STATUS LPAREN identifier RPAREN EQ state { record(24); }
    | AUTOSTART LPAREN identifier RPAREN EQ boolean { record(25); }
    ;

state
    : RUNNING { record(26); }
    | STOPPED { record(27); }
    | ERROR { record(28); }
    ;

boolean
    : TRUE { record(29); }
    | FALSE { record(30); }
    ;

identifier
    : ID { record(31); }
    ;
%%

static const char *const rules[] = {
    "program -> statements",
    "statements -> statement",
    "statements -> statement statements",
    "statement -> process_dec",
    "statement -> group_dec",
    "statement -> command",
    "statement -> conditional",
    "statement -> loop",
    "process_dec -> 'process' identifier process_body ';'",
    "process_body -> '{' 'depends_on' ':' identifier_list '}'",
    "process_body -> epsilon",
    "group_dec -> 'group' identifier '=' '[' identifier_list ']' ';'",
    "identifier_list -> identifier",
    "identifier_list -> identifier ',' identifier_list",
    "command -> action '(' identifier ')' ';'",
    "action -> 'start'",
    "action -> 'stop'",
    "action -> 'enable'",
    "action -> 'disable'",
    "conditional -> 'if' '(' condition ')' '{' statements '}' else_clause",
    "else_clause -> 'else' '{' statements '}'",
    "else_clause -> epsilon",
    "loop -> 'for' '(' identifier 'in' identifier ')' '{' statements '}'",
    "condition -> 'status' '(' identifier ')' '==' state",
    "condition -> 'autostart' '(' identifier ')' '==' boolean",
    "state -> 'RUNNING'",
    "state -> 'STOPPED'",
    "state -> 'ERROR'",
    "boolean -> 'true'",
    "boolean -> 'false'",
    "identifier -> id",
};

static int *trace;
static size_t count, capacity;

static void record(int rule)
{
    if (count == capacity) {
        capacity = capacity ? capacity * 2 : 64;
        trace = grow(trace, capacity * sizeof *trace);
    }
    trace[count++] = rule;
}

void yyerror(const char *message)
{
    if (pif_failed)
        return;
    if (strcmp(message, "syntax error") != 0)
        fprintf(stderr, "%s\n", message);
    else if (!lookahead)
        fprintf(stderr, "Syntax error at EOF: unexpected end of input\n");
    else {
        fprintf(stderr, "Syntax error at ");
        print_location();
        fprintf(stderr, ": unexpected '%s'\n", lookahead ? lookahead : "");
    }
}

static void print_grammar(void)
{
    for (size_t i = 0; i < sizeof rules / sizeof *rules; ++i) {
        const char *separator = strstr(rules[i], " -> ");
        printf("Rule %zu: %.*s ::= %s\n", i + 1,
               (int)(separator - rules[i]), rules[i], separator + 4);
    }
}

int main(int argc, char **argv)
{
    int pif = argc > 1 && strcmp(argv[1], "--pif") == 0;
    if (argc == 2 && strcmp(argv[1], "--grammar") == 0) {
        print_grammar();
        return EXIT_SUCCESS;
    }
    if ((pif && argc != 3) || (!pif && (argc > 2 ||
        (argc == 2 && argv[1][0] == '-' && strcmp(argv[1], "-") != 0)))) {
        fprintf(stderr, "Usage: %s [PIF.csv | --pif PIF.csv | --grammar]\n", argv[0]);
        return EXIT_FAILURE;
    }

    const char *path = argc > 1 ? argv[pif ? 2 : 1] : "-";
    FILE *input = strcmp(path, "-") == 0 ? stdin : fopen(path, "r");
    if (!input) {
        perror(path);
        return EXIT_FAILURE;
    }
    yyin = input;
    int status = yyparse();
    if (status == 0 && !pif_failed) {
        for (size_t i = 0; i < count; ++i)
            printf("%s%d", i == 0 ? "" : " ", trace[i]);
        putchar('\n');
    } else {
        fprintf(stderr, "Parsing failed. No complete production string was produced.\n");
        status = 1;
    }

    free(trace);
    free_pif();
    if (input != stdin)
        fclose(input);
    return status ? EXIT_FAILURE : EXIT_SUCCESS;
}
