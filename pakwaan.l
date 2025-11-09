%{
#include <stdio.h>
#include <string.h>

int line_no = 1;

void print_token(const char *type, const char *lexeme) {
    printf("Line %d: %s -> %s\n", line_no, type, lexeme);
}
%}

%option noyywrap

DIGIT      [0-9]
LETTER     [A-Za-z]
ID         [A-Za-z_][A-Za-z0-9_]*
INT        {DIGIT}+
FLOAT      [0-9]+"."[0-9]+
STRING     \"([^\"\\]|\\.)*\"
%%

\n                          { line_no++; }


"PakaaiShuru"               { print_token("KEYWORD", yytext); }
"TarikaBanao"               { print_token("KEYWORD", yytext); }
"PuraHissa"                 { print_token("KEYWORD", yytext); }
"ChotaHissa"                { print_token("KEYWORD", yytext); }
"Nishaan"                   { print_token("KEYWORD", yytext); }
"Tay"                       { print_token("KEYWORD", yytext); }
"SahiHai"                   { print_token("KEYWORD", yytext); }
"GhalatHai"                 { print_token("KEYWORD", yytext); }
"AgarHalat"                 { print_token("KEYWORD", yytext); }
"Warna"                     { print_token("KEYWORD", yytext); }
"JabTakGhoom"               { print_token("KEYWORD", yytext); }
"DawatPesh"                 { print_token("KEYWORD", yytext); }
"lohissalao"                { print_token("KEYWORD", yytext); }
"WapasiDe"                  { print_token("KEYWORD", yytext); }
"Shuru"                     { print_token("KEYWORD", yytext); }


"="                         { print_token("OP_ASSIGN", yytext); }
"+"                         { print_token("OP_PLUS", yytext); }
"-"                         { print_token("OP_MINUS", yytext); }
"*"                         { print_token("OP_MULT", yytext); }
"/"                         { print_token("OP_DIV", yytext); }
"=="                        { print_token("OP_EQ", yytext); }
"!="                        { print_token("OP_NEQ", yytext); }
">"                         { print_token("OP_GT", yytext); }
"<"                         { print_token("OP_LT", yytext); }


"{"                         { print_token("LBRACE", yytext); }
"}"                         { print_token("RBRACE", yytext); }
";"                         { print_token("SEMICOLON", yytext); }
"("                         { print_token("LPAREN", yytext); }
")"                         { print_token("RPAREN", yytext); }


{FLOAT}                     { print_token("NUMBER_FLOAT", yytext); }
{INT}                       { print_token("NUMBER_INT", yytext); }


{STRING}                    { print_token("STRING", yytext); }


{ID}                        { print_token("IDENTIFIER", yytext); }
\/\*([^*]|\*+[^*/])*\*+\/    { for (char *p = yytext; *p; ++p) if (*p == '\n') line_no++; }

[ \t\r]+                    { /* ignore */ }


.                           { printf("Line %d: Error ---> %s (invalid token)\n", line_no, yytext); }

%%

int main(int argc, char **argv) {
    if (argc > 1) yyin = fopen(argv[1], "r");
    yylex();
    return 0;
}
