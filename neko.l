%{
#include <stdio.h>
#include <string.h>
#include "parser.tab.h"   

FILE *tokfile;
FILE *errfile;
%}


%option noyywrap
%option yylineno

DIGIT       [0-9]
INT         {DIGIT}+
FLOAT       ({DIGIT}+\.{DIGIT}+([eE][+-]?{DIGIT}+)?)|({DIGIT}+[eE][+-]?{DIGIT}+)
ID          [A-Za-z_][A-Za-z0-9_]*
STRING      \"([^\"\\]|\\.)*\"
CHAR        \'([^\'\\]|\\.)\'
WS          [ \t\r]+
NEWLINE     \n

%%

"//".*                     { }
"/*"([^*]|\*+[^*/])*\*+"/" { }

{NEWLINE}                  { }
{WS}                       { }

{STRING}   { return STRING; }
{CHAR}     { return STRING; }
{FLOAT}    { return NUMBER; }
{INT}      { return NUMBER; }

":="       { return CUSTOM_ASSIGN; }
"++"       { return INC; }
"+"        { return PLUS; }
"<"        { return LT; }
">"        { return GT; }
"="        { return ASSIGN; }

"{"|"}"|"("|")"|";"|"," { return yytext[0]; }

"nya"        { return nya; }
"paw"        { return paw; }
"nyan"       { return nyan; }
"nyaif"      { return nyaif; }
"nyalse"     { return nyalse; }
"purr"       { return purr; }
"fur"        { return fur; }
"nap"        { return nap; }

{ID}         { return ID; }

.            { return yytext[0]; }

%%
