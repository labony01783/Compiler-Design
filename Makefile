input = input.txt
output = output.txt

main: lexer.l parser.y
	bison -d parser.y 
	flex lexer.l 
	gcc parser.tab.c lex.yy.c
	./a <ex1.txt> output.txt
	

clean:
	del parser.tab.c parser.tab.h lex.yy.c $(OUTPUT)
example1: ex1_lexer.l ex1_parser.y
	bison -d ex1_parser.y
	flex ex1_lexer.l
	gcc ex1_parser.tab.c lex.yy.c -o parser
	./parser <ex1.txt> output.txt
example2: ex2_lexer.l ex2_parser.y
	bison -d ex2_parser.y
	flex ex2_lexer.l
	gcc ex2_parser.tab.c lex.yy.c -o parser2
	./parser2 <ex2.txt> output.txt
example4: ex4_lexer.l ex4_parser.y
	bison -d ex4_parser.y
	flex ex4_lexer.l
	gcc ex4_parser.tab.c lex.yy.c -o parser4
	./parser4 <ex4.txt> output.txt