%{
#include <stdio.h>
#include <stdlib.h>

extern int yylineno;
extern char *yytext;
int yylex(void);
void yyerror(const char *s);
%}

%token nya paw nyan nyaif nyalse purr fur nap
%token ID NUMBER STRING
%token ASSIGN PLUS LT GT INC CUSTOM_ASSIGN

%start Program

%%

Program
    : nya ID '(' ')' Block nap ';'
        { printf("Syntax analysis successful\n"); }
    ;

Block
    : '{' StmtList '}'
    ;

StmtList
    : Statement StmtList
    | /* empty */
    ;

Statement
    : Declaration
    | Assignment
    | IfStmt
    | LoopStmt
    | OutputStmt
    ;

Declaration
    : paw ID ASSIGN Expr ';'
    | fur ID ASSIGN Expr ';'
    ;

Assignment
    : ID ASSIGN Expr ';'
    | ID CUSTOM_ASSIGN Expr ';'
    ;

IfStmt
    : nyaif '(' Expr ')' Block nyalse Block
    ;

LoopStmt
    : purr '(' Expr ')' Block
    ;

OutputStmt
    : nyan '(' Expr ')' ';'
    ;

Expr
    : Expr PLUS Expr
    | Expr LT Expr
    | Expr GT Expr
    | ID
    | NUMBER
    | STRING
    ;

%%

void yyerror(const char *s)
{
    printf("Syntax Error at line %d near '%s'\n", yylineno, yytext);
}

int main()
{
    yyparse();
    return 0;
}
