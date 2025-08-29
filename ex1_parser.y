%{
#include <stdio.h>
	#include <stdlib.h>
	#include <string.h>
       #include "symtab.c"
	void yyerror();
	extern int lineno;
	extern int yylex();
%}

%union {
    char str_val[100];
      int int_val;

}
%token IF ELIF ELSE PRINT INPUT
%token ADDOP SUBOP MULOP DIVOP EQUOP GT LT ASSIGN
%token LPAREN RPAREN COLON SEMI
%token FLOAT
%token <str_val> ID  STRING
%token<str_val> ICONST
%token<str_val> FCONST


%type<int_val> type constant expr

%left LT GT LE GE EQUAL /*LT GT has lowest precedence*/
%left ADDOP SUBOP
%left MULOP DIVOP /*MULOP has highest precedence*/

%start program

%%

program:
      statements
    ;

statements:
      statements statement
    | /* empty */
    ;

statement:
          type ID ASSIGN INPUT LPAREN STRING RPAREN
          {
                insert($2, $1);
             }
         | print_statement
         | if_statement
         ;
type  : FLOAT {$$=REAL_TYPE;}

print_statement:
                  PRINT LPAREN STRING RPAREN
                | PRINT LPAREN ID RPAREN
                ;

if_statement:
      IF  expr  COLON statements optional_elif_else
    ;

optional_elif_else:
      ELIF  expr  COLON statements optional_elif_else
    | ELSE COLON statements
    | /* empty */
    ;

expr:constant           { $$= $1; }
    | ID           
       { if(idcheck($1)==0)
            yyerror();
      else     
         $$ = gettype($1);
         } 
    | expr ADDOP expr
    | expr SUBOP expr
    | expr MULOP expr
    | expr DIVOP expr
    | expr EQUOP expr
        {
        if(typecheck($1, $3)==0)
           yyerror();
        else
          $$ = typecheck($1, $3);
    }
    | expr GT expr   {
        if(typecheck($1, $3)==0)
           yyerror();
        else
          $$ = typecheck($1, $3);
    }
    | expr LT expr
    ;
constant: ICONST {$$ = INT_TYPE;}
        | FCONST  {$$ = REAL_TYPE;}
        ;

%%

void yyerror() {
    printf("Syntax error at line %d\n", lineno);
   fflush(stdout);
}

int main() {
    yyparse();
    return 0;
}
