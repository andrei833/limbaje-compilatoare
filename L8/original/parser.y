%{
#include <stdio.h>
#include <stdlib.h>
#include "grammar.h"

static FILE *input;
static int *trace;
static size_t count, capacity;
static int invalid_token;

static int yylex(void)
{
    int token = read_token(input);
    if (token < 0) {
        invalid_token = 1;
        return 0;
    }
    return token ? 257 + token : 0;
}

static void record(int rule)
{
    if (count == capacity) {
        capacity = capacity ? capacity * 2 : 64;
        int *grown = realloc(trace, capacity * sizeof *trace);
        if (!grown) {
            perror("realloc");
            exit(EXIT_FAILURE);
        }
        trace = grown;
    }
    trace[count++] = rule;
}

static void yyerror(const char *message)
{
    fprintf(stderr, "Yacc: %s\n", message);
}
%}

%token T_1 258
%token T_2 259
%token T_3 260
%token T_4 261
%token T_5 262
%token T_6 263
%token T_7 264
%token T_8 265
%token T_9 266
%token T_10 267
%token T_11 268
%token T_12 269
%token T_13 270
%token T_14 271
%token T_15 272
%token T_16 273
%token T_17 274
%token T_18 275
%token T_19 276
%token T_20 277
%token T_21 278
%token T_22 279
%token T_23 280
%token T_24 281
%token T_25 282
%token T_26 283
%token T_27 284
%token T_28 285
%token T_29 286
%token T_30 287
%start program
%%
program: statements { record(1); } ;
statements: statement statements_tail { record(2); } ;
statements_tail: statement statements_tail { record(3); } ;
statements_tail: /* empty */ { record(4); } ;
statement: process_dec { record(5); } ;
statement: group_dec { record(6); } ;
statement: command { record(7); } ;
statement: conditional { record(8); } ;
statement: loop { record(9); } ;
process_dec: T_24 identifier process_body T_5 { record(10); } ;
process_body: T_29 T_14 T_4 identifier_list T_30 { record(11); } ;
process_body: /* empty */ { record(12); } ;
group_dec: T_20 identifier T_6 T_11 identifier_list T_12 T_5 { record(13); } ;
identifier_list: identifier identifier_list_tail { record(14); } ;
identifier_list_tail: T_3 identifier identifier_list_tail { record(15); } ;
identifier_list_tail: /* empty */ { record(16); } ;
command: action T_1 identifier T_2 T_5 { record(17); } ;
action: T_25 { record(18); } ;
action: T_27 { record(19); } ;
action: T_17 { record(20); } ;
action: T_15 { record(21); } ;
conditional: T_22 T_1 condition T_2 T_29 statements T_30 else_clause { record(22); } ;
else_clause: T_16 T_29 statements T_30 { record(23); } ;
else_clause: /* empty */ { record(24); } ;
loop: T_19 T_1 identifier T_23 identifier T_2 T_29 statements T_30 { record(25); } ;
condition: T_26 T_1 identifier T_2 T_7 state { record(26); } ;
condition: T_13 T_1 identifier T_2 T_7 boolean { record(27); } ;
state: T_9 { record(28); } ;
state: T_10 { record(29); } ;
state: T_8 { record(30); } ;
boolean: T_28 { record(31); } ;
boolean: T_18 { record(32); } ;
identifier: T_21 { record(33); } ;
%%

int main(int argc, char **argv)
{
    if (argc != 2) {
        fprintf(stderr, "Usage: %s INPUT.pif\n", argv[0]);
        return EXIT_FAILURE;
    }
    input = fopen(argv[1], "r");
    if (!input) {
        perror(argv[1]);
        return EXIT_FAILURE;
    }
    int result = yyparse();
    if (invalid_token) {
        yyerror("invalid token");
        result = 1;
    }
    if (!result) {
        for (size_t i = 0; i < count; ++i)
            printf("%s%d", i ? " " : "", trace[i]);
        putchar('\n');
    }
    free(trace);
    fclose(input);
    return result ? EXIT_FAILURE : EXIT_SUCCESS;
}
