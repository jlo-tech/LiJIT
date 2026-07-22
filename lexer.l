%{

#include "parser.tab.h"

%}

%option noyywrap

%%

[0-9]+ 	{yylval.sval = strdup(yytext); return INT;}

[a-zA-Z_]+ {yylval.sval = strdup(yytext); return KEYW;}

[\(\)] {return *yytext;}

[ \t] ; // Skip whitespaces

%%

