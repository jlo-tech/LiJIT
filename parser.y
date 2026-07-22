%{

#include <stdio.h>

int yylex(void);
void yyerror(const char* s);

%}

%union {
	char* sval;
}

%token <sval> INT
%token <sval> KEYW

%%

program: program block
	   | block
	   ; 

block: '(' KEYW exprl ')';

exprl: exprl expr
	 | expr
	 ;

expr: INT
	;


//INT '+' INT {printf("%d", $1 + $3);};

%%

void yyerror(const char *s) {
    fprintf(stderr, "Error: %s\n", s);
}

int main(int argc, char* argv[])
{
	return yyparse();
}
