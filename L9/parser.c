

#include <ctype.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <time.h>

enum {
  MAX_TERMINALS = 64,
  MAX_SYMBOLS = 128,
  MAX_RULES = 128,
  MAX_RHS = 16,
  MAX_NAME = 64,
  MAX_LINE = 1024
};

typedef uint64_t Set;

struct rule {
  int lhs;
  size_t count;
  int rhs[MAX_RHS];
};

static int terminal_count;
static int symbol_count;
static size_t rule_count;

static char names[MAX_SYMBOLS][MAX_NAME];
static struct rule rules[MAX_RULES];

static Set first[MAX_SYMBOLS];
static Set follow[MAX_SYMBOLS];
static int nullable[MAX_SYMBOLS];
static int table[MAX_SYMBOLS][MAX_TERMINALS];

/* ---------- Grammar Loader (replaces generated grammar.h) ---------- */

static int find_name(char list[][MAX_NAME], int count, const char *target) {
  for (int i = 0; i < count; ++i) {
    if (strcmp(list[i], target) == 0)
      return i;
  }
  return -1;
}

static int compare_strings(const void *a, const void *b) {
  return strcmp((const char *)a, (const char *)b);
}

static char *trim_whitespace(char *text) {
  while (*text && isspace((unsigned char)*text))
    ++text;
  size_t len = strlen(text);
  while (len > 0 && isspace((unsigned char)text[len - 1]))
    text[--len] = '\0';
  return text;
}

static int load_grammar(const char *path) {
  struct raw_rule {
    char lhs[MAX_NAME];
    size_t count;
    char rhs[MAX_RHS][MAX_NAME];
  };

  FILE *file = fopen(path, "r");
  if (!file) {
    perror(path);
    return 0;
  }

  struct raw_rule *raw = calloc(MAX_RULES, sizeof *raw);
  if (!raw) {
    perror("calloc");
    fclose(file);
    return 0;
  }

  char nonterminals[MAX_SYMBOLS][MAX_NAME];
  char terminals[MAX_TERMINALS][MAX_NAME];
  int nt_count = 0;
  int t_count = 0;
  char line[MAX_LINE];

  /* Pass 1: Read rules and collect unique nonterminals in order of appearance.
   */
  while (fgets(line, sizeof line, file)) {
    char *trimmed = trim_whitespace(line);
    if (trimmed[0] == '\0' || trimmed[0] == '#')
      continue;

    /* Old arrow-only check:
     * char *arrow = strstr(trimmed, "->");
     * if (!arrow) { ... }
     * *arrow = '\0';
     * char *lhs = trim_whitespace(trimmed);
     * char *rhs_text = trim_whitespace(arrow + 2);
     */
    size_t sep_len = 3;
    char *sep = strstr(trimmed, "::=");
    if (!sep) {
      sep_len = 2;
      sep = strstr(trimmed, "->");
    }
    if (!sep) {
      fprintf(stderr, "Grammar error: missing '::=' or '->' in line: %s\n",
              trimmed);
      free(raw);
      fclose(file);
      return 0;
    }
    *sep = '\0';

    char *lhs = trim_whitespace(trimmed);
    char *rhs_text = trim_whitespace(sep + sep_len);
    if (lhs[0] == '\0' || strlen(lhs) >= MAX_NAME) {
      fprintf(stderr, "Grammar error: invalid LHS '%s'\n", lhs);
      free(raw);
      fclose(file);
      return 0;
    }
    if (rule_count >= MAX_RULES) {
      fprintf(stderr, "Grammar error: too many rules (max %d)\n", MAX_RULES);
      free(raw);
      fclose(file);
      return 0;
    }

    struct raw_rule *r = &raw[rule_count++];
    strcpy(r->lhs, lhs);

    if (find_name(nonterminals, nt_count, lhs) < 0) {
      if (nt_count >= MAX_SYMBOLS) {
        fprintf(stderr, "Grammar error: too many nonterminals\n");
        free(raw);
        fclose(file);
        return 0;
      }
      strcpy(nonterminals[nt_count++], lhs);
    }

    /* Split RHS symbols by whitespace; "epsilon" becomes an empty RHS. */
    char *cursor = rhs_text;
    while (*cursor) {
      while (*cursor && isspace((unsigned char)*cursor))
        ++cursor;
      if (!*cursor)
        break;

      char *start = cursor;
      while (*cursor && !isspace((unsigned char)*cursor))
        ++cursor;
      size_t len = (size_t)(cursor - start);
      if (len >= MAX_NAME) {
        fprintf(stderr, "Grammar error: symbol name too long\n");
        free(raw);
        fclose(file);
        return 0;
      }

      char token[MAX_NAME];
      memcpy(token, start, len);
      token[len] = '\0';

      if (strcmp(token, "epsilon") == 0)
        continue;

      if (r->count >= MAX_RHS) {
        fprintf(stderr, "Grammar error: RHS too long for %s\n", lhs);
        free(raw);
        fclose(file);
        return 0;
      }
      strcpy(r->rhs[r->count++], token);
    }
  }
  fclose(file);

  if (rule_count == 0) {
    fprintf(stderr, "Grammar error: no rules found in %s\n", path);
    free(raw);
    return 0;
  }

  /* Pass 2: Any RHS symbol that is not a nonterminal is a terminal. */
  for (size_t i = 0; i < rule_count; ++i) {
    for (size_t j = 0; j < raw[i].count; ++j) {
      const char *sym = raw[i].rhs[j];
      if (find_name(nonterminals, nt_count, sym) < 0 &&
          find_name(terminals, t_count, sym) < 0) {
        if (t_count >= MAX_TERMINALS - 1) {
          fprintf(stderr, "Grammar error: more than %d terminals\n",
                  MAX_TERMINALS - 1);
          free(raw);
          return 0;
        }
        strcpy(terminals[t_count++], sym);
      }
    }
  }

  /* Sort terminals lexicographically and put "$" at index 0 to match Lab 7 &
   * Lab 8. */
  qsort(terminals, (size_t)t_count, sizeof terminals[0], compare_strings);

  if (1 + t_count + nt_count > MAX_SYMBOLS) {
    fprintf(stderr, "Grammar error: too many symbols (max %d)\n", MAX_SYMBOLS);
    free(raw);
    return 0;
  }

  strcpy(names[0], "$");
  for (int i = 0; i < t_count; ++i)
    strcpy(names[1 + i], terminals[i]);
  terminal_count = 1 + t_count;

  for (int i = 0; i < nt_count; ++i)
    strcpy(names[terminal_count + i], nonterminals[i]);
  symbol_count = terminal_count + nt_count;

  /* Pass 3: Convert string symbols into integer indices for fast table lookup.
   */
  for (size_t i = 0; i < rule_count; ++i) {
    rules[i].lhs = find_name(names, symbol_count, raw[i].lhs);
    rules[i].count = raw[i].count;
    for (size_t j = 0; j < raw[i].count; ++j)
      rules[i].rhs[j] = find_name(names, symbol_count, raw[i].rhs[j]);
  }

  free(raw);
  return 1;
}

/* ---------- FIRST, FOLLOW, and LL(1) Table Construction ---------- */

static Set first_of(const int *rhs, size_t count, int *empty) {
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

static int add_to_set(Set *target, Set values) {
  Set previous = *target;
  *target |= values;
  return previous != *target;
}

static int build_table(void) {
  for (int i = 0; i < terminal_count; ++i)
    first[i] = UINT64_C(1) << i;
  follow[rules[0].lhs] = 1; /* Terminal 0 ("$") is end-of-input. */

  int changed;
  do {
    changed = 0;
    for (size_t i = 0; i < rule_count; ++i) {
      const struct rule *rule = &rules[i];
      int empty;
      changed |= add_to_set(&first[rule->lhs],
                            first_of(rule->rhs, rule->count, &empty));
      if (empty && !nullable[rule->lhs]) {
        nullable[rule->lhs] = 1;
        changed = 1;
      }
    }
  } while (changed);

  do {
    changed = 0;
    for (size_t i = 0; i < rule_count; ++i) {
      const struct rule *rule = &rules[i];
      for (size_t j = 0; j < rule->count; ++j) {
        int symbol = rule->rhs[j], empty;
        if (symbol < terminal_count)
          continue;
        Set suffix = first_of(rule->rhs + j + 1, rule->count - j - 1, &empty);
        changed |= add_to_set(&follow[symbol],
                              suffix | (empty ? follow[rule->lhs] : 0));
      }
    }
  } while (changed);

  for (size_t i = 0; i < rule_count; ++i) {
    const struct rule *rule = &rules[i];
    int empty;
    Set lookahead = first_of(rule->rhs, rule->count, &empty);
    if (empty)
      lookahead |= follow[rule->lhs];
    for (int j = 0; j < terminal_count; ++j) {
      if (!(lookahead & (UINT64_C(1) << j)))
        continue;
      if (table[rule->lhs][j]) {
        fprintf(stderr, "LL(1) conflict at %s on %s\n", names[rule->lhs],
                names[j]);
        return 0;
      }
      table[rule->lhs][j] = (int)i + 1;
    }
  }
  return 1;
}

/* ---------- Unified Token Reader (PIF CSV, Raw Tokens, or .dsl Source)
 * ---------- */

enum input_mode { MODE_AUTO = 0, MODE_SOURCE, MODE_PIF, MODE_TOKENS };

struct token_reader {
  FILE *input;
  enum input_mode mode;
  int initialized;
  int line;
  int id_terminal;
  int lexical_error;
  char lexeme[MAX_NAME];
};

static int find_terminal(const char *word) {
  for (int i = 1; i < terminal_count; ++i) {
    if (strcmp(word, names[i]) == 0)
      return i;
  }
  return -1;
}

static int has_suffix(const char *text, const char *suffix) {
  size_t tlen = strlen(text);
  size_t slen = strlen(suffix);
  return tlen >= slen && strcmp(text + tlen - slen, suffix) == 0;
}

static void init_reader(struct token_reader *reader, FILE *input,
                        enum input_mode mode, const char *path) {
  reader->input = input;
  reader->mode = mode;
  reader->initialized = 0;
  reader->line = 1;
  reader->id_terminal = find_terminal("id");
  reader->lexical_error = 0;
  reader->lexeme[0] = '\0';

  if (reader->mode == MODE_AUTO) {
    char header[256];
    if (fgets(header, sizeof header, input)) {
      header[strcspn(header, "\r\n")] = '\0';
      if (strcmp(header, "Token,ST Reference") == 0) {
        reader->mode = MODE_PIF;
        reader->initialized = 1;
        return;
      }
      rewind(input);
    }
    reader->mode = has_suffix(path, ".tokens") ? MODE_TOKENS : MODE_SOURCE;
    reader->initialized = 1;
  }
}

/* Old Lab 8 read_token() only accepted PIF CSV or whitespace-separated tokens:
 *
 * static int read_token(FILE *input) {
 *     static int pif = -1;
 *     char word[256];
 *     if (pif < 0) { ... check "Token,ST Reference" ... }
 *     if (pif) { ... read CSV row ... }
 *     else if (fscanf(input, "%255s", word) != 1) { ... }
 *     for (int i = 1; i < TERMINALS; ++i)
 *         if (strcmp(word, names[i]) == 0) return i;
 *     return -1;
 * }
 */

static int read_pif_token(struct token_reader *reader) {
  char row[256];
  if (!reader->initialized) {
    reader->initialized = 1;
    if (!fgets(row, sizeof row, reader->input))
      return ferror(reader->input) ? -1 : 0;
    row[strcspn(row, "\r\n")] = '\0';
    if (strcmp(row, "Token,ST Reference") != 0)
      rewind(reader->input);
  }

  if (!fgets(row, sizeof row, reader->input))
    return ferror(reader->input) ? -1 : 0;
  if (!strchr(row, '\n') && !feof(reader->input))
    return -1;

  if (strncmp(row, "\",\",", 4) == 0) {
    row[0] = ',';
    row[1] = '\0';
  } else {
    char *separator = strchr(row, ',');
    if (!separator)
      return -1;
    *separator = '\0';
  }
  return find_terminal(row);
}

static int read_raw_token(struct token_reader *reader) {
  char word[256];
  if (fscanf(reader->input, "%255s", word) != 1)
    return ferror(reader->input) ? -1 : 0;
  return find_terminal(word);
}

static int read_source_token(struct token_reader *reader) {
  int ch;
  while ((ch = fgetc(reader->input)) != EOF) {
    if (ch == '\n') {
      ++reader->line;
      continue;
    }
    if (ch == ' ' || ch == '\t' || ch == '\r')
      continue;

    /* Keywords and identifiers: [A-Za-z0-9_]+ */
    if (isalnum((unsigned char)ch) || ch == '_') {
      char word[MAX_NAME];
      size_t len = 0;
      word[len++] = (char)ch;
      while ((ch = fgetc(reader->input)) != EOF &&
             (isalnum((unsigned char)ch) || ch == '_')) {
        if (len + 1 >= sizeof word) {
          fprintf(stderr, "Lexical error on line %d: identifier too long\n",
                  reader->line);
          reader->lexical_error = 1;
          return -1;
        }
        word[len++] = (char)ch;
      }
      if (ch != EOF)
        ungetc(ch, reader->input);
      word[len] = '\0';

      int token = find_terminal(word);
      if (token >= 0) {
        strcpy(reader->lexeme, word);
        return token;
      }
      if (isalpha((unsigned char)word[0]) && reader->id_terminal >= 0) {
        strcpy(reader->lexeme, word);
        return reader->id_terminal;
      }

      fprintf(stderr, "Lexical error on line %d: '%s'\n", reader->line, word);
      reader->lexical_error = 1;
      return -1;
    }

    /* Two-character equality operator "==" vs single "=". */
    if (ch == '=') {
      int next = fgetc(reader->input);
      if (next == '=') {
        int eq_token = find_terminal("==");
        if (eq_token >= 0) {
          strcpy(reader->lexeme, "==");
          return eq_token;
        }
      } else if (next != EOF) {
        ungetc(next, reader->input);
      }
      int assign_token = find_terminal("=");
      if (assign_token >= 0) {
        strcpy(reader->lexeme, "=");
        return assign_token;
      }
    }

    /* Single-character punctuation terminals: ( ) { } [ ] , : ; */
    char single[2] = {(char)ch, '\0'};
    int token = find_terminal(single);
    if (token >= 0) {
      strcpy(reader->lexeme, single);
      return token;
    }

    fprintf(stderr, "Lexical error on line %d: '%c'\n", reader->line, (char)ch);
    reader->lexical_error = 1;
    return -1;
  }

  return ferror(reader->input) ? -1 : 0;
}

static int read_token(struct token_reader *reader) {
  if (reader->mode == MODE_PIF)
    return read_pif_token(reader);
  if (reader->mode == MODE_TOKENS)
    return read_raw_token(reader);
  return read_source_token(reader);
}

/* ---------- LL(1) Stack Parser & Father-Sibling Parse Tree ---------- */

struct node {
  int symbol;
  size_t father;
  size_t sibling;
};

static void *resize(void *memory, size_t size) {
  void *result = realloc(memory, size);
  if (!result) {
    perror("realloc");
    exit(EXIT_FAILURE);
  }
  return result;
}

static struct node *nodes;
static size_t node_count;
static size_t node_capacity;

static size_t append_node(int symbol, size_t father) {
  if (node_count == node_capacity) {
    node_capacity = node_capacity ? node_capacity * 2 : 64;
    nodes = resize(nodes, node_capacity * sizeof *nodes);
  }
  nodes[node_count] = (struct node){symbol, father, 0};
  return ++node_count;
}

/* ---------- Mini-DSL Runtime Evaluator & Timing (--time) ---------- */

enum {
  MAX_PROCS = 64,
  MAX_DEPS = 16,
  MAX_GROUPS = 32,
  MAX_MEMBERS = 32,
  MAX_BINDINGS = 8
};

enum proc_status { ST_STOPPED = 0, ST_RUNNING = 1, ST_ERROR = 2 };

struct lexed_token {
  char text[MAX_NAME];
};

struct process_entry {
  char name[MAX_NAME];
  int status;
  int autostart;
  int deps[MAX_DEPS];
  int dep_count;
};

struct group_entry {
  char name[MAX_NAME];
  int members[MAX_MEMBERS];
  int member_count;
};

struct loop_binding {
  char var[MAX_NAME];
  int proc_idx;
};

struct vm_state {
  struct process_entry procs[MAX_PROCS];
  int proc_count;
  struct group_entry groups[MAX_GROUPS];
  int group_count;
  struct loop_binding bindings[MAX_BINDINGS];
  int binding_depth;
  size_t group_decls;
  size_t cond_checks;
  size_t commands_run;
};

static const char *status_name(int status) {
  if (status == ST_RUNNING)
    return "RUNNING";
  if (status == ST_ERROR)
    return "ERROR";
  return "STOPPED";
}

static int find_or_add_proc(struct vm_state *vm, const char *name) {
  for (int i = 0; i < vm->proc_count; ++i) {
    if (strcmp(vm->procs[i].name, name) == 0)
      return i;
  }
  if (vm->proc_count >= MAX_PROCS)
    return 0;
  int idx = vm->proc_count++;
  strcpy(vm->procs[idx].name, name);
  vm->procs[idx].status = ST_STOPPED;
  vm->procs[idx].autostart = 0;
  vm->procs[idx].dep_count = 0;
  return idx;
}

static int resolve_proc(struct vm_state *vm, const char *name) {
  for (int i = vm->binding_depth - 1; i >= 0; --i) {
    if (strcmp(vm->bindings[i].var, name) == 0)
      return vm->bindings[i].proc_idx;
  }
  return find_or_add_proc(vm, name);
}

static int find_group(const struct vm_state *vm, const char *name) {
  for (int i = 0; i < vm->group_count; ++i) {
    if (strcmp(vm->groups[i].name, name) == 0)
      return i;
  }
  return -1;
}

static void stop_recursive(struct vm_state *vm, int idx) {
  vm->procs[idx].status = ST_STOPPED;
  for (int i = 0; i < vm->proc_count; ++i) {
    if (i == idx || vm->procs[i].status == ST_STOPPED)
      continue;
    for (int d = 0; d < vm->procs[i].dep_count; ++d) {
      if (vm->procs[i].deps[d] == idx) {
        stop_recursive(vm, i);
        break;
      }
    }
  }
}

static size_t skip_block(const struct lexed_token *tokens, size_t end,
                         size_t open_brace) {
  int depth = 0;
  for (size_t i = open_brace; i < end; ++i) {
    if (strcmp(tokens[i].text, "{") == 0)
      ++depth;
    else if (strcmp(tokens[i].text, "}") == 0 && --depth == 0)
      return i + 1;
  }
  return end;
}

static void eval_block(struct vm_state *vm, const struct lexed_token *tokens,
                       size_t start, size_t end) {
  size_t pos = start;
  while (pos < end) {
    const char *kw = tokens[pos].text;

    if (strcmp(kw, "process") == 0) {
      int p = find_or_add_proc(vm, tokens[pos + 1].text);
      pos += 2;
      if (pos < end && strcmp(tokens[pos].text, "{") == 0) {
        pos += 3; /* Skip "{", "depends_on", ":" */
        while (pos < end && strcmp(tokens[pos].text, "}") != 0) {
          if (strcmp(tokens[pos].text, ",") != 0) {
            int dep = find_or_add_proc(vm, tokens[pos].text);
            if (vm->procs[p].dep_count < MAX_DEPS)
              vm->procs[p].deps[vm->procs[p].dep_count++] = dep;
          }
          ++pos;
        }
        if (pos < end)
          ++pos; /* Skip "}" */
      }
      if (pos < end && strcmp(tokens[pos].text, ";") == 0)
        ++pos;
      continue;
    }

    if (strcmp(kw, "group") == 0) {
      if (vm->group_count < MAX_GROUPS) {
        struct group_entry *g = &vm->groups[vm->group_count++];
        strcpy(g->name, tokens[pos + 1].text);
        g->member_count = 0;
        pos += 4; /* Skip "group", id, "=", "[" */
        while (pos < end && strcmp(tokens[pos].text, "]") != 0) {
          if (strcmp(tokens[pos].text, ",") != 0 &&
              g->member_count < MAX_MEMBERS) {
            g->members[g->member_count++] =
                find_or_add_proc(vm, tokens[pos].text);
          }
          ++pos;
        }
        ++vm->group_decls;
      }
      while (pos < end && strcmp(tokens[pos].text, ";") != 0)
        ++pos;
      if (pos < end)
        ++pos;
      continue;
    }

    if (strcmp(kw, "if") == 0) {
      const char *fn = tokens[pos + 2].text;
      int p = resolve_proc(vm, tokens[pos + 4].text);
      const char *expected = tokens[pos + 7].text;
      int cond_true = 0;

      ++vm->cond_checks;
      if (strcmp(fn, "status") == 0) {
        int want = ST_STOPPED;
        if (strcmp(expected, "RUNNING") == 0)
          want = ST_RUNNING;
        else if (strcmp(expected, "ERROR") == 0)
          want = ST_ERROR;
        cond_true = (vm->procs[p].status == want);
      } else {
        int want = (strcmp(expected, "true") == 0);
        cond_true = (vm->procs[p].autostart == want);
      }

      size_t body_open = pos + 9;
      size_t after_then = skip_block(tokens, end, body_open);
      if (cond_true)
        eval_block(vm, tokens, body_open + 1, after_then - 1);

      if (after_then < end && strcmp(tokens[after_then].text, "else") == 0) {
        size_t else_open = after_then + 1;
        size_t after_else = skip_block(tokens, end, else_open);
        if (!cond_true)
          eval_block(vm, tokens, else_open + 1, after_else - 1);
        pos = after_else;
      } else {
        pos = after_then;
      }
      continue;
    }

    if (strcmp(kw, "for") == 0) {
      const char *var_name = tokens[pos + 2].text;
      int g = find_group(vm, tokens[pos + 4].text);
      size_t body_open = pos + 6;
      size_t after_loop = skip_block(tokens, end, body_open);

      if (g >= 0 && vm->binding_depth < MAX_BINDINGS) {
        int depth_slot = vm->binding_depth++;
        strcpy(vm->bindings[depth_slot].var, var_name);
        for (int m = 0; m < vm->groups[g].member_count; ++m) {
          vm->bindings[depth_slot].proc_idx = vm->groups[g].members[m];
          eval_block(vm, tokens, body_open + 1, after_loop - 1);
        }
        --vm->binding_depth;
      }
      pos = after_loop;
      continue;
    }

    /* Command statement: start/stop/enable/disable(<id>); */
    int p = resolve_proc(vm, tokens[pos + 2].text);
    if (strcmp(kw, "start") == 0)
      vm->procs[p].status = ST_RUNNING;
    else if (strcmp(kw, "stop") == 0)
      stop_recursive(vm, p);
    else if (strcmp(kw, "enable") == 0)
      vm->procs[p].autostart = 1;
    else if (strcmp(kw, "disable") == 0)
      vm->procs[p].autostart = 0;
    ++vm->commands_run;
    pos += 5;
  }
}

static char *read_entire_file(const char *path) {
  FILE *file = fopen(path, "rb");
  if (!file) {
    perror(path);
    exit(EXIT_FAILURE);
  }
  if (fseek(file, 0, SEEK_END) != 0) {
    perror("fseek");
    fclose(file);
    exit(EXIT_FAILURE);
  }
  long size = ftell(file);
  if (size < 0) {
    perror("ftell");
    fclose(file);
    exit(EXIT_FAILURE);
  }
  rewind(file);
  char *buf = malloc((size_t)size + 1);
  if (!buf) {
    perror("malloc");
    fclose(file);
    exit(EXIT_FAILURE);
  }
  size_t read_bytes = fread(buf, 1, (size_t)size, file);
  buf[read_bytes] = '\0';
  fclose(file);
  return buf;
}

static size_t scan_buffer(const char *src, int id_terminal, int *out_ids,
                          size_t max_ids) {
  size_t count = 0;
  const char *p = src;
  while (*p) {
    unsigned char ch = (unsigned char)*p;
    if (ch == ' ' || ch == '\t' || ch == '\r' || ch == '\n') {
      ++p;
      continue;
    }
    if (isalnum(ch) || ch == '_') {
      char word[MAX_NAME];
      size_t len = 0;
      while (*p && (isalnum((unsigned char)*p) || *p == '_')) {
        if (len + 1 < sizeof word)
          word[len++] = *p;
        ++p;
      }
      word[len] = '\0';
      int token = find_terminal(word);
      if (token < 0 && isalpha((unsigned char)word[0]))
        token = id_terminal;
      if (token < 0 || count >= max_ids)
        return 0;
      out_ids[count++] = token;
      continue;
    }
    if (ch == '=') {
      if (p[1] == '=') {
        int eq_token = find_terminal("==");
        if (eq_token >= 0) {
          if (count >= max_ids)
            return 0;
          out_ids[count++] = eq_token;
          p += 2;
          continue;
        }
      }
      int assign_token = find_terminal("=");
      if (assign_token < 0 || count >= max_ids)
        return 0;
      out_ids[count++] = assign_token;
      ++p;
      continue;
    }
    char single[2] = {(char)ch, '\0'};
    int token = find_terminal(single);
    if (token < 0 || count >= max_ids)
      return 0;
    out_ids[count++] = token;
    ++p;
  }
  return count;
}

static size_t parse_token_ids(const int *token_ids, size_t token_count,
                              int *stack, size_t stack_cap) {
  size_t depth = 1;
  size_t pos = 0;
  size_t prods = 0;
  stack[0] = rules[0].lhs;

  while (depth && pos <= token_count) {
    int symbol = stack[depth - 1];
    int token = (pos < token_count) ? token_ids[pos] : 0;
    if (symbol < terminal_count) {
      if (symbol != token)
        return 0;
      --depth;
      ++pos;
      continue;
    }
    int number = table[symbol][token];
    if (!number)
      return 0;
    --depth;
    ++prods;
    const struct rule *rule = &rules[number - 1];
    if (depth + rule->count > stack_cap)
      return 0;
    for (size_t i = rule->count; i > 0; --i)
      stack[depth++] = rule->rhs[i - 1];
  }
  return (depth == 0 && pos == token_count) ? prods : 0;
}

static double elapsed_ms_since(clock_t start, clock_t end) {
  return ((double)(end - start) * 1000.0) / (double)CLOCKS_PER_SEC;
}

static void benchmark_program(const char *input_path, int id_terminal,
                              const struct lexed_token *tokens,
                              size_t token_count, size_t productions,
                              size_t tree_nodes, size_t runs) {
  char *source = read_entire_file(input_path);
  size_t stack_cap = token_count * 4 + 64;
  int *token_ids = malloc((token_count + 1) * sizeof *token_ids);
  int *parse_stack = malloc(stack_cap * sizeof *parse_stack);
  struct vm_state *vm = malloc(sizeof *vm);
  if (!token_ids || !parse_stack || !vm) {
    perror("malloc");
    exit(EXIT_FAILURE);
  }

  volatile size_t sink = 0;

  clock_t lex_start = clock();
  size_t scanned = 0;
  for (size_t r = 0; r < runs; ++r) {
    scanned = scan_buffer(source, id_terminal, token_ids, token_count + 1);
    sink += scanned;
  }
  clock_t lex_end = clock();

  clock_t parse_start = clock();
  size_t parsed_prods = 0;
  for (size_t r = 0; r < runs; ++r) {
    parsed_prods =
        parse_token_ids(token_ids, token_count, parse_stack, stack_cap);
    sink += parsed_prods;
  }
  clock_t parse_end = clock();

  clock_t exec_start = clock();
  for (size_t r = 0; r < runs; ++r) {
    memset(vm, 0, sizeof *vm);
    eval_block(vm, tokens, 0, token_count);
    sink += vm->commands_run + vm->cond_checks + (size_t)vm->procs[0].status;
  }
  clock_t exec_end = clock();
  (void)sink;

  if (scanned != token_count || parsed_prods != productions) {
    fprintf(stderr, "Benchmark mismatch: scanned=%zu/%zu, prods=%zu/%zu\n",
            scanned, token_count, parsed_prods, productions);
    exit(EXIT_FAILURE);
  }

  double lex_ms = elapsed_ms_since(lex_start, lex_end);
  double parse_ms = elapsed_ms_since(parse_start, parse_end);
  double exec_ms = elapsed_ms_since(exec_start, exec_end);

  printf("Accepted (%zu tokens, %zu productions, %zu tree nodes)\n",
         token_count, productions, tree_nodes);
  printf("Per run: %zu groups, %zu condition checks, %zu commands\n",
         vm->group_decls, vm->cond_checks, vm->commands_run);
  printf("Lexing time    (%zu runs): %.3f ms (%.4f us/run)\n", runs, lex_ms,
         (lex_ms * 1000.0) / (double)runs);
  printf("Parsing time   (%zu runs): %.3f ms (%.4f us/run)\n", runs, parse_ms,
         (parse_ms * 1000.0) / (double)runs);
  printf("Execution time (%zu runs): %.3f ms (%.4f us/run)\n", runs, exec_ms,
         (exec_ms * 1000.0) / (double)runs);
  puts("Final state:");
  for (int i = 0; i < vm->proc_count; ++i) {
    printf("  %s: status=%s, autostart=%s\n", vm->procs[i].name,
           status_name(vm->procs[i].status),
           vm->procs[i].autostart ? "true" : "false");
  }
  free(source);
  free(token_ids);
  free(parse_stack);
  free(vm);
}

static int parse(struct token_reader *reader, const char *input_path,
                 int show_tree, int show_time, size_t runs) {
  size_t depth = 1, capacity = 64, count = 0, trace_capacity = 64;
  size_t *stack = resize(NULL, capacity * sizeof *stack);
  int *trace = resize(NULL, trace_capacity * sizeof *trace);
  struct lexed_token *lexed = NULL;
  size_t lexed_count = 0, lexed_capacity = 0;
  stack[0] = append_node(rules[0].lhs, 0);

  int token = read_token(reader);
  while (depth && token >= 0) {
    size_t index = stack[depth - 1];
    int symbol = nodes[index - 1].symbol;
    if (symbol < terminal_count) {
      if (symbol != token)
        break;
      if (show_time) {
        if (lexed_count == lexed_capacity) {
          lexed_capacity = lexed_capacity ? lexed_capacity * 2 : 64;
          lexed = resize(lexed, lexed_capacity * sizeof *lexed);
        }
        strcpy(lexed[lexed_count++].text, reader->lexeme);
      }
      --depth;
      token = read_token(reader);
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
    if (show_time) {
      benchmark_program(input_path, reader->id_terminal, lexed, lexed_count,
                        count, node_count, runs);
    } else {
      for (size_t i = 0; i < count; ++i)
        printf("%s%d", i ? " " : "", trace[i]);
      putchar('\n');
    }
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
  } else if (!reader->lexical_error) {
    const char *near_token = token < 0 ? "invalid token" : names[token];
    if (reader->mode == MODE_SOURCE)
      fprintf(stderr, "Syntax error on line %d near %s\n", reader->line,
              near_token);
    else
      fprintf(stderr, "Syntax error near %s\n", near_token);
  }

  free(lexed);
  free(stack);
  free(trace);
  free(nodes);
  return accepted ? EXIT_SUCCESS : EXIT_FAILURE;
}

/* ---------- Command-Line Interface ---------- */

static void print_usage(const char *program) {
  /* Old Lab 8 CLI:
   * fprintf(stderr, "Usage: %s [--tree] INPUT.pif\n", argv[0]);
   */
  fprintf(stderr,
          "Usage: %s [--tree] [--time] [--runs N] [--source|--pif|--tokens] "
          "GRAMMAR_FILE INPUT_FILE\n",
          program);
}

int main(int argc, char **argv) {
  int show_tree = 0;
  int show_time = 0;
  size_t runs = 100000;
  enum input_mode mode = MODE_AUTO;
  const char *positional[2] = {NULL, NULL};
  int pos_count = 0;

  for (int i = 1; i < argc; ++i) {
    if (strcmp(argv[i], "--tree") == 0) {
      show_tree = 1;
    } else if (strcmp(argv[i], "--time") == 0) {
      show_time = 1;
    } else if (strcmp(argv[i], "--runs") == 0) {
      if (i + 1 >= argc) {
        print_usage(argv[0]);
        return EXIT_FAILURE;
      }
      char *endptr = NULL;
      unsigned long parsed = strtoul(argv[++i], &endptr, 10);
      if (argv[i][0] == '\0' || *endptr != '\0' || parsed == 0) {
        fprintf(stderr, "Invalid --runs value: %s\n", argv[i]);
        return EXIT_FAILURE;
      }
      runs = (size_t)parsed;
    } else if (strcmp(argv[i], "--source") == 0) {
      mode = MODE_SOURCE;
    } else if (strcmp(argv[i], "--pif") == 0) {
      mode = MODE_PIF;
    } else if (strcmp(argv[i], "--tokens") == 0) {
      mode = MODE_TOKENS;
    } else if (argv[i][0] == '-') {
      fprintf(stderr, "Unknown option: %s\n", argv[i]);
      print_usage(argv[0]);
      return EXIT_FAILURE;
    } else if (pos_count < 2) {
      positional[pos_count++] = argv[i];
    } else {
      print_usage(argv[0]);
      return EXIT_FAILURE;
    }
  }

  if (pos_count != 2) {
    print_usage(argv[0]);
    return EXIT_FAILURE;
  }

  const char *grammar_path = positional[0];
  const char *input_path = positional[1];

  if (!load_grammar(grammar_path))
    return EXIT_FAILURE;

  FILE *input = fopen(input_path, "r");
  if (!input) {
    perror(input_path);
    return EXIT_FAILURE;
  }

  struct token_reader reader;
  init_reader(&reader, input, mode, input_path);

  if (show_time && reader.mode != MODE_SOURCE) {
    fprintf(stderr, "--time requires Mini-DSL source input (.dsl)\n");
    fclose(input);
    return EXIT_FAILURE;
  }

  int result =
      build_table()
          ? parse(&reader, input_path, show_tree, show_time, runs)
          : EXIT_FAILURE;
  fclose(input);
  return result;
}
