%{
#include <stdio.h>
#include <string.h>

/*
   Neko++ Lexical Analyzer
  
*/

FILE *tokfile;   // file for saving tokens
FILE *errfile;   // file for saving errors
%}

%option noyywrap
%option yylineno


DIGIT       [0-9]
INT         {DIGIT}+
FLOAT       ({DIGIT}+\.{DIGIT}+([eE][+-]?{DIGIT}+)?)|({DIGIT}+[eE][+-]?{DIGIT}+)
ID          [A-Za-z_][A-Za-z0-9_]*
STRING      \"([^\"\\]|\\.)*\"
CHAR        \'([^\'\\]|\\.)\'
NEWLINE     \n
WS          [ \t\r]+

%%


"//".*                    { /* ignore single-line comments */ }
"/*"([^*]|\*+[^*/])*\*+"/" { /* skip multi-line comments */ }


{NEWLINE}                 { yylineno++; }
{WS}                      { /* just skip spaces and tabs */ }


{STRING} {
    printf("Line %d: STRING → %s\n", yylineno, yytext);
    fprintf(tokfile, "Line %d: STRING → %s\n", yylineno, yytext);
}
{CHAR} {
    printf("Line %d: CHARACTER → %s\n", yylineno, yytext);
    fprintf(tokfile, "Line %d: CHARACTER → %s\n", yylineno, yytext);
}


{FLOAT} {
    printf("Line %d: NUMBER → %s\n", yylineno, yytext);
    fprintf(tokfile, "Line %d: NUMBER → %s\n", yylineno, yytext);
}
{INT} {
    printf("Line %d: NUMBER → %s\n", yylineno, yytext);
    fprintf(tokfile, "Line %d: NUMBER → %s\n", yylineno, yytext);
}


":=" {
    printf("Line %d: OPERATOR → %s\n", yylineno, yytext);
    fprintf(tokfile, "Line %d: OPERATOR → %s\n", yylineno, yytext);
}
"++"|"--"|"=="|"!="|"<="|">="|"+"|"-"|"*"|"/"|"%"|"="|"<"|">" {
    printf("Line %d: OPERATOR → %s\n", yylineno, yytext);
    fprintf(tokfile, "Line %d: OPERATOR → %s\n", yylineno, yytext);
}


"{"|"}"|"("|")"|","|";"|"->"|"::" {
    printf("Line %d: PUNCTUATION → %s\n", yylineno, yytext);
    fprintf(tokfile, "Line %d: PUNCTUATION → %s\n", yylineno, yytext);
}


{ID} {
    const char *keywords[] = {
        "nya","paw","nyan","mew","nyaif","nyalse",
        "purr","scratch","charm","returnmeow",
        "catnip","hiss","claw","fur","nap"
    };

    int found = 0;
    for (int i = 0; i < 15; i++) {
        if (strcmp(yytext, keywords[i]) == 0) {
            printf("Line %d: KEYWORD → %s\n", yylineno, yytext);
            fprintf(tokfile, "Line %d: KEYWORD → %s\n", yylineno, yytext);
            found = 1;
            break;
        }
    }

    if (!found) {
        printf("Line %d: IDENTIFIER → %s\n", yylineno, yytext);
        fprintf(tokfile, "Line %d: IDENTIFIER → %s\n", yylineno, yytext);
    }
}


. {
    printf("Line %d: ERROR → %s (invalid token)\n", yylineno, yytext);
    fprintf(errfile, "Line %d: ERROR → %s (invalid token)\n", yylineno, yytext);
}

%%

int main(int argc, char **argv)
{
    FILE *source;

    if (argc > 1) {
        source = fopen(argv[1], "r");
        if (!source) {
            perror("Unable to open input file");
            return 1;
        }
        yyin = source;
    }

    // create output files
    tokfile = fopen("tokens.txt", "w");
    errfile = fopen("error.log", "w");

    if (!tokfile || !errfile) {
        perror("Unable to create output files");
        return 1;
    }

    // start lexical analysis
    yylex();

    // close files before exit
    fclose(tokfile);
    fclose(errfile);
    if (argc > 1) fclose(source);

    return 0;
}
