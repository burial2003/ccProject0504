# Compiler Construction Project – Phase 2
## Neko++ Syntax Analyzer (Lex + Yacc)

### Student Name:
Burhan Anwar  L1f22bscs0504

### Course:
Compiler Construction

### Project Description:
This project is the Phase-2 implementation of a compiler for a custom language called **Neko++**.
In this phase, a **syntax analyzer (parser)** is developed using **Bison (Yacc)** and integrated with the
**lexical analyzer** from Phase-1 created using **Flex**.

The lexer breaks the source code into tokens, while the parser checks whether the program
follows the grammar rules of the Neko++ language.

---

### Files Description:
- `neko.l`  
  Lex file that performs lexical analysis and generates tokens.

- `parser.y`  
  Yacc file that defines grammar rules and validates syntax.

- `lex.yy.c`  
  Auto-generated C file from Flex.

- `parser.tab.c` and `parser.tab.h`  
  Auto-generated files from Bison.

- `test.neko`  
  Sample Neko++ program used for testing.

- `neko_parser`  
  Final compile
