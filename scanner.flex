import java_cup.runtime.Symbol;

%%

%class Scanner
%cup
%full
%line
%char
%eofval{
    return new Symbol(Tokens.EOF, "EOF");
%eofval}

digit   = [0-9]
letter  = [a-zA-Z]
id      = {letter}({letter}|{digit}|"_")*
ws      = [ \t\r\n\f]+

%%

"int"      { return new Symbol(Tokens.INT, yytext()); }
"while"    { return new Symbol(Tokens.WHILE, yytext()); }

"+"        { return new Symbol(Tokens.PLUS, yytext()); }
"-"        { return new Symbol(Tokens.MINUS, yytext()); }
"*"        { return new Symbol(Tokens.MULT, yytext()); }
"/"        { return new Symbol(Tokens.DIV, yytext()); }
"="        { return new Symbol(Tokens.ATRIB, yytext()); }
";"        { return new Symbol(Tokens.SEMI, yytext()); }
"("        { return new Symbol(Tokens.LPAREN, yytext()); }
")"        { return new Symbol(Tokens.RPAREN, yytext()); }

{id}       { return new Symbol(Tokens.ID, yytext()); }
{digit}+   { return new Symbol(Tokens.NUM, Integer.parseInt(yytext())); }

{ws}       { /* ignora espaços/brancos */ }

/* Erro léxico com "panic mode" (descarta caractere ilegal) */
. {
    System.err.println(
        "Erro léxico: caractere ilegal '" + yytext() +
        "' na linha " + yyline + ", coluna " + yychar
    );
    /* não retorna token, só ignora e continua */
}
