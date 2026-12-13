/* C translation of Lab 7's LL(1) algorithm. */
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include "grammar.h"

typedef uint64_t Set;
static Set first[SYMBOLS], follow[SYMBOLS];
static int nullable[SYMBOLS], table[SYMBOLS][TERMINALS];

static Set first_of(const int *rhs, size_t count, int *empty)
{
    Set result = 0;
    for (size_t i = 0; i < count; ++i) {
        result |= first[rhs[i]];
        if (!nullable[rhs[i]]) {
            *empty = 0;
            return result;
        }
    }
    *empty = 1;
    return result;
}

static int add(Set *target, Set values)
{
    Set previous = *target;
    *target |= values;
    return previous != *target;
}

static int build_table(void)
{
    for (int i = 0; i < TERMINALS; ++i)
        first[i] = UINT64_C(1) << i;
    follow[rules[0].lhs] = 1; /* Terminal zero is end of input. */

    int changed;
    do {
        changed = 0;
        for (size_t i = 0; i < RULES; ++i) {
            const struct rule *rule = &rules[i];
            int empty;
            changed |= add(&first[rule->lhs], first_of(rule->rhs, rule->count, &empty));
            if (empty && !nullable[rule->lhs]) {
                nullable[rule->lhs] = 1;
                changed = 1;
            }
        }
    } while (changed);

    do {
        changed = 0;
        for (size_t i = 0; i < RULES; ++i) {
            const struct rule *rule = &rules[i];
            for (size_t j = 0; j < rule->count; ++j) {
                int symbol = rule->rhs[j], empty;
                if (symbol < TERMINALS)
                    continue;
                Set suffix = first_of(rule->rhs + j + 1, rule->count - j - 1, &empty);
                changed |= add(&follow[symbol], suffix | (empty ? follow[rule->lhs] : 0));
            }
        }
    } while (changed);

    for (size_t i = 0; i < RULES; ++i) {
        const struct rule *rule = &rules[i];
        int empty;
        Set lookahead = first_of(rule->rhs, rule->count, &empty);
        if (empty)
            lookahead |= follow[rule->lhs];
        for (int j = 0; j < TERMINALS; ++j) {
            if (!(lookahead & (UINT64_C(1) << j)))
                continue;
            if (table[rule->lhs][j]) {
                fprintf(stderr, "LL(1) conflict at %s on %s\n",
                        names[rule->lhs], names[j]);
                return 0;
            }
            table[rule->lhs][j] = (int)i + 1;
        }
    }
    return 1;
}

struct node {
    int symbol;
    size_t father, sibling;
};

static void *resize(void *memory, size_t size)
{
    void *result = realloc(memory, size);
    if (!result) {
        perror("realloc");
        exit(EXIT_FAILURE);
    }
    return result;
}

static struct node *nodes;
static size_t node_count, node_capacity;

static size_t append_node(int symbol, size_t father)
{
    if (node_count == node_capacity) {
        node_capacity = node_capacity ? node_capacity * 2 : 64;
        nodes = resize(nodes, node_capacity * sizeof *nodes);
    }
    nodes[node_count] = (struct node){symbol, father, 0};
    return ++node_count;
}

static int parse(FILE *input, int show_tree)
{
    size_t depth = 1, capacity = 64, count = 0, trace_capacity = 64;
    size_t *stack = resize(NULL, capacity * sizeof *stack);
    int *trace = resize(NULL, trace_capacity * sizeof *trace);
    stack[0] = append_node(rules[0].lhs, 0);
    int token = read_token(input);
    while (depth && token >= 0) {
        size_t index = stack[depth - 1];
        int symbol = nodes[index - 1].symbol;
        if (symbol < TERMINALS) {
            if (symbol != token)
                break;
            --depth;
            token = read_token(input);
            continue;
        }
        int number = table[symbol][token];
        if (!number)
            break;
        --depth;
        if (count == trace_capacity) {
            trace_capacity *= 2;
            trace = resize(trace, trace_capacity * sizeof *trace);
        }
        trace[count++] = number;
        const struct rule *rule = &rules[number - 1];
        if (!rule->count) {
            append_node(-1, index);
            continue;
        }
        size_t first_child = node_count + 1;
        for (size_t i = 0; i < rule->count; ++i) {
            size_t child = append_node(rule->rhs[i], index);
            if (i)
                nodes[child - 2].sibling = child;
        }
        while (depth + rule->count > capacity) {
            capacity *= 2;
            stack = resize(stack, capacity * sizeof *stack);
        }
        for (size_t i = rule->count; i > 0; --i)
            stack[depth++] = first_child + i - 1;
    }

    int accepted = depth == 0 && token == 0;
    if (accepted) {
        for (size_t i = 0; i < count; ++i)
            printf("%s%d", i ? " " : "", trace[i]);
        putchar('\n');
        if (show_tree) {
            puts("Index | Symbol | Father | Right Sibling");
            for (size_t i = 0; i < node_count; ++i) {
                struct node node = nodes[i];
                printf("%zu | %s | %ld | %ld\n", i + 1,
                       node.symbol < 0 ? "epsilon" : names[node.symbol],
                       node.father ? (long)node.father : -1,
                       node.sibling ? (long)node.sibling : -1);
            }
        }
    } else {
        fprintf(stderr, "Syntax error near %s\n", token < 0 ? "invalid token" : names[token]);
    }
    free(stack);
    free(trace);
    free(nodes);
    return accepted ? EXIT_SUCCESS : EXIT_FAILURE;
}

int main(int argc, char **argv)
{
    int tree = argc == 3 && strcmp(argv[1], "--tree") == 0;
    if (argc != 2 && !tree) {
        fprintf(stderr, "Usage: %s [--tree] INPUT.pif\n", argv[0]);
        return EXIT_FAILURE;
    }
    const char *path = argv[1 + tree];
    FILE *input = fopen(path, "r");
    if (!input) {
        perror(path);
        return EXIT_FAILURE;
    }
    int result = build_table() ? parse(input, tree) : EXIT_FAILURE;
    fclose(input);
    return result;
}
