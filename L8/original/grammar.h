#ifndef LAB8_GRAMMAR_H
#define LAB8_GRAMMAR_H
#include <stdio.h>
#include <string.h>

enum { TERMINALS = 31, SYMBOLS = 49, RULES = 33 };
static const char *const names[SYMBOLS] = {"$", "(", ")", ",", ":", ";", "=", "==", "ERROR", "RUNNING", "STOPPED", "[", "]", "autostart", "depends_on", "disable", "else", "enable", "false", "for", "group", "id", "if", "in", "process", "start", "status", "stop", "true", "{", "}", "<program>", "<statements>", "<statements_tail>", "<statement>", "<process_dec>", "<process_body>", "<group_dec>", "<identifier_list>", "<identifier_list_tail>", "<command>", "<action>", "<conditional>", "<else_clause>", "<loop>", "<condition>", "<state>", "<boolean>", "<identifier>"};

#ifndef LAB8_YACC
static const struct rule {
    int lhs;
    size_t count;
    int rhs[9];
} rules[RULES] = {
    {31, 1, {32}},
    {32, 2, {34, 33}},
    {33, 2, {34, 33}},
    {33, 0, {0}},
    {34, 1, {35}},
    {34, 1, {37}},
    {34, 1, {40}},
    {34, 1, {42}},
    {34, 1, {44}},
    {35, 4, {24, 48, 36, 5}},
    {36, 5, {29, 14, 4, 38, 30}},
    {36, 0, {0}},
    {37, 7, {20, 48, 6, 11, 38, 12, 5}},
    {38, 2, {48, 39}},
    {39, 3, {3, 48, 39}},
    {39, 0, {0}},
    {40, 5, {41, 1, 48, 2, 5}},
    {41, 1, {25}},
    {41, 1, {27}},
    {41, 1, {17}},
    {41, 1, {15}},
    {42, 8, {22, 1, 45, 2, 29, 32, 30, 43}},
    {43, 4, {16, 29, 32, 30}},
    {43, 0, {0}},
    {44, 9, {19, 1, 48, 23, 48, 2, 29, 32, 30}},
    {45, 6, {26, 1, 48, 2, 7, 46}},
    {45, 6, {13, 1, 48, 2, 7, 47}},
    {46, 1, {9}},
    {46, 1, {10}},
    {46, 1, {8}},
    {47, 1, {28}},
    {47, 1, {18}},
    {48, 1, {21}},
};
#endif

static int read_token(FILE *input)
{
    static int pif = -1;
    char word[256];
    if (pif < 0) {
        if (!fgets(word, sizeof word, input))
            return ferror(input) ? -1 : 0;
        word[strcspn(word, "\r\n")] = '\0';
        pif = strcmp(word, "Token,ST Reference") == 0;
        if (!pif)
            rewind(input);
    }
    if (pif) {
        if (!fgets(word, sizeof word, input))
            return ferror(input) ? -1 : 0;
        if (!strchr(word, '\n') && !feof(input))
            return -1;
        if (strncmp(word, "\",\",", 4) == 0) {
            word[0] = ',';
            word[1] = '\0';
        } else {
            char *separator = strchr(word, ',');
            if (!separator)
                return -1;
            *separator = '\0';
        }
    } else if (fscanf(input, "%255s", word) != 1) {
        return ferror(input) ? -1 : 0;
    }
    for (int i = 1; i < TERMINALS; ++i)
        if (strcmp(word, names[i]) == 0)
            return i;
    return -1;
}
#endif
