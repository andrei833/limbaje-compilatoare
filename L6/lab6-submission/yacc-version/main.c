#include <errno.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include "pif.h"
#include "y.tab.h"

static size_t line;
static char *buffer;
static size_t buffer_capacity;
FILE *yyin;
const char *lookahead;
int pif_failed;

static const struct {
    const char *value;
    int token;
} fixed[] = {
    {"process", PROCESS}, {"depends_on", DEPENDS_ON}, {"group", GROUP},
    {"start", START}, {"stop", STOP}, {"enable", ENABLE}, {"disable", DISABLE},
    {"if", IF}, {"else", ELSE}, {"for", FOR}, {"in", IN},
    {"status", STATUS}, {"autostart", AUTOSTART},
    {"RUNNING", RUNNING}, {"STOPPED", STOPPED}, {"ERROR", ERROR},
    {"true", TRUE}, {"false", FALSE},
    {"==", EQ}, {"=", ASSIGN}, {"(", LPAREN}, {")", RPAREN},
    {"{", LBRACE}, {"}", RBRACE}, {"[", LBRACKET}, {"]", RBRACKET},
    {",", COMMA}, {":", COLON}, {";", SEMI}
};

static struct pif_row {
    long bucket, index;
    int token;
    char *value;
} *rows;
static size_t count, capacity;
static size_t token_line;

void *grow(void *memory, size_t size)
{
    void *result = realloc(memory, size);
    if (!result) {
        perror("realloc");
        exit(EXIT_FAILURE);
    }
    return result;
}

static int token_for(const char *value)
{
    for (size_t i = 0; i < sizeof fixed / sizeof *fixed; ++i)
        if (strcmp(value, fixed[i].value) == 0)
            return fixed[i].token;

    const char *letters = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz";
    const char *word = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789_";
    return *value && strchr(letters, *value) && value[strspn(value, word)] == '\0' ? ID : 0;
}

static const char *category_for(int token, const char *value)
{
    switch (token) {
    case ID:
        return "IDENTIFIER";
    case RUNNING: case STOPPED: case ERROR: case TRUE: case FALSE:
        return "CONSTANT";
    default:
        return value;
    }
}

static int save_token(int token, const char *value, long bucket, long index)
{
    if (count == capacity) {
        capacity = capacity ? capacity * 2 : 64;
        rows = grow(rows, capacity * sizeof *rows);
    }
    char *copy = strcpy(grow(NULL, strlen(value) + 1), value);
    rows[count++] = (struct pif_row){bucket, index, token, copy};
    token_line = line;
    lookahead = yylval.text = copy;
    return token;
}

static int pif_error(const char *message);

static char *csv_field(char **cursor)
{
    char *field = *cursor;
    if (!field)
        return NULL;

    char *end;
    char *separator;
    if (*field == '"') {
        ++field;
        end = strchr(field, '"');
        if (!end || (end[1] != ',' && end[1] != '\0'))
            return NULL;
        separator = end + 1;
    } else {
        end = field + strcspn(field, ",");
        separator = end;
    }
    *cursor = *separator == ',' ? separator + 1 : NULL;
    *end = '\0';
    return field;
}

static int pif_token(char *row)
{
    const char *reference = csv_field(&row);
    const char *category = csv_field(&row);
    const char *value = csv_field(&row);
    if (!reference || !category || !value || row)
        return pif_error("malformed CSV row");

    long bucket, index;
    int consumed = 0;
    if (sscanf(reference, "(%ld , %ld )%n", &bucket, &index, &consumed) != 2 ||
        !consumed || reference[consumed])
        return pif_error("invalid ST reference");

    int token = token_for(value);
    const char *expected = category_for(token, value);
    int symbol = expected != value;
    if (!token || strcmp(category, expected) != 0 ||
        (symbol ? bucket < 0 || index < 0 : bucket != -1 || index != -1))
        return pif_error("invalid category, value, or ST reference");
    if (symbol) {
        for (size_t i = 0; i < count; ++i) {
            int same_value = strcmp(rows[i].value, value) == 0;
            int same_reference = rows[i].bucket == bucket && rows[i].index == index;
            if (same_value != same_reference)
                return pif_error("inconsistent ST reference");
        }
    }

    int result = save_token(token, value, bucket, index);
    return result;
}

static int pif_error(const char *message)
{
    fprintf(stderr, "PIF error at CSV row %zu: %s\n", line, message);
    pif_failed = 1;
    return 0;
}

void free_pif(void)
{
    for (size_t i = 0; i < count; ++i)
        free(rows[i].value);
    free(rows);
    free(buffer);
}

void print_location(void)
{
    fprintf(stderr, "PIF token %zu (CSV row %zu)", count, token_line);
}

static int read_row(void)
{
    size_t length = 0;
    int ch;
    while ((ch = fgetc(yyin)) != EOF && ch != '\n') {
        if (ch == '\0') {
            ++line;
            pif_error("invalid byte in CSV row");
            return 0;
        }
        if (length + 1 >= buffer_capacity) {
            buffer_capacity = buffer_capacity ? buffer_capacity * 2 : 128;
            buffer = grow(buffer, buffer_capacity);
        }
        buffer[length++] = (char)ch;
    }
    if (ferror(yyin)) {
        ++line;
        pif_error("could not read CSV");
        return 0;
    }
    if (ch == EOF && length == 0)
        return 0;
    if (!buffer) {
        buffer_capacity = 128;
        buffer = grow(NULL, buffer_capacity);
    }
    if (length && buffer[length - 1] == '\r')
        --length;
    buffer[length] = '\0';
    ++line;
    return 1;
}

int yylex(void)
{
    lookahead = NULL;
    if (line == 0) {
        if (!read_row())
            return pif_failed ? 0 : pif_error("missing CSV header");
        char *cursor = buffer;
        const char *reference = csv_field(&cursor);
        const char *category = csv_field(&cursor);
        const char *value = csv_field(&cursor);
        if (!reference || !category || !value || cursor ||
            strcmp(reference, "ST Index (bucket, index)") ||
            strcmp(category, "Token / Category") || strcmp(value, "Value"))
            return pif_error("unexpected CSV header");
    }
    return read_row() ? pif_token(buffer) : 0;
}
