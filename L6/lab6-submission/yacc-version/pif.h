#ifndef PIF_H
#define PIF_H

#include <stdio.h>

extern FILE *yyin;
extern const char *lookahead;
extern int pif_failed;

void *grow(void *memory, size_t size);
void print_location(void);
void free_pif(void);

#endif
