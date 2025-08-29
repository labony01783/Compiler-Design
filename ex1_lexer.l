%option noyywrap
%{
#include "ex1_parser.tab.h"
#include <string.h>
#include <stdlib.h>
int lineno = 1;
void yyerror();
%}

alpha   [a-zA-Z]
digit   [0-9]
alnum   {alpha}|{digit}
id      ({alpha}|_)({alpha}|_|{digit})*
ICONST    [0-9]{digit}*
FCONST    {digit}*"."{digit}+


%%

"//".*                  { /* ignore comments */ }

"if"                     { printf("%s -> IF\n", yytext); return IF; }
"elif"                   { printf("%s -> ELIF\n", yytext); return ELIF; }
"else"                   { printf("%s -> ELSE\n", yytext); return ELSE; }
"print"                  { printf("%s -> PRINT\n", yytext); return PRINT; }
"input"                  { printf("%s -> INPUT\n", yytext); return INPUT; }
"float"                  { printf("%s -> INPUT\n", yytext); return FLOAT; }

{ICONST}    { printf("%s -> INPUT\n", yytext);return ICONST;}
{FCONST}    { printf("%s -> INPUT\n", yytext);return FCONST;}

\"[^\"]*\"               { strcpy(yylval.str_val, yytext); printf("%s -> STRING\n", yytext); return STRING; }

{id}                     { strcpy(yylval.str_val, yytext); printf("%s -> ID\n", yytext); return ID; }

"+"                      { printf("%s -> ADDOP\n", yytext); return ADDOP; }
"-"                      { printf("%s -> SUBOP\n", yytext); return SUBOP; }
"*"                      { printf("%s -> MULOP\n", yytext); return MULOP; }
"/"                      { printf("%s -> DIVOP\n", yytext); return DIVOP; }
"=="                     { printf("%s -> EQUOP\n", yytext); return EQUOP; }
">"                      { printf("%s -> GT\n", yytext); return GT; }
"<"                      { printf("%s -> LT\n", yytext); return LT; }

"("                      { printf("%s -> LPAREN\n", yytext); return LPAREN; }
")"                      { printf("%s -> RPAREN\n", yytext); return RPAREN; }
":"                      { printf("%s -> COLON\n", yytext); return COLON; }
";"       { return SEMI; }
"="       { return ASSIGN; }

[ \t]+                   { /* skip whitespace */ }
"\n"                     { lineno++; }
.                        { printf("Unknown -> %s\n", yytext); }

%%
