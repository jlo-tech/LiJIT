all:
	bison -d parser.y
	flex lexer.l
	gcc lex.yy.c parser.tab.c -o jit

clean:
	rm -r jit
	rm -r parser.tab.h
	rm -r parser.tab.c
	rm -r lex.yy.c
