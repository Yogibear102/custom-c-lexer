%{
#include <stdio.h>
%}

%option noyywrap

%x COMMENT

DIGIT       [0-9]
LETTER      [a-zA-Z_]
ID          {LETTER}({LETTER}|{DIGIT})*
INT_CONST   {DIGIT}+
FLOAT_CONST ({DIGIT}+"."{DIGIT}*|"."{DIGIT}+)
CHAR_CONST  '([^\\\n]|\\.)'
STRING      \"([^\\\n]|\\.)*\"

%%

"//".*                  { /* ignore single-line comment */ }
"/*"                    { BEGIN(COMMENT); }
<COMMENT>"*/"           { BEGIN(INITIAL); }
<COMMENT>.|\n           { /* eat comment */ }

(auto|break|case|char|const|continue|default|do|double|else|enum|extern|float|for|goto|if|int|long|register|return|short|signed|sizeof|static|struct|switch|typedef|union|unsigned|void|volatile|while) {
    printf("KEYWORD : %s\n", yytext);
}

{ID} {
    printf("IDENTIFIER : %s\n", yytext);
}

{FLOAT_CONST} {
    printf("FLOAT_CONST : %s\n", yytext);
}

{INT_CONST} {
    printf("INT_CONST : %s\n", yytext);
}

{CHAR_CONST} {
    printf("CHAR_CONST : %s\n", yytext);
}

{STRING} {
    printf("STRING_LITERAL : %s\n", yytext);
}

"++"|"--"               { printf("INC_DEC_OP : %s\n", yytext); }
"=="|"!="|"<="|">="|"<"|">" { printf("REL_OP : %s\n", yytext); }
"&&"|"||"|"!"           { printf("LOGICAL_OP : %s\n", yytext); }
"+"|"-"|"*"|"/"|"%"     { printf("ARITH_OP : %s\n", yytext); }
"="|"+="|"-="|"*="|"/="|"%=" { printf("ASSIGN_OP : %s\n", yytext); }
"&"|"|"|"^"|"~"|"<<"|">>" { printf("BITWISE_OP : %s\n", yytext); }

"{"|"}"|"("|")"|"["|"]"|";"|","|"."|"->" {
    printf("PUNCTUATOR : %s\n", yytext);
}

"#".* {
    printf("PREPROCESSOR : %s\n", yytext);
}

[ \t\r\n]+              { /* ignore */ }

. {
    printf("UNKNOWN : %s\n", yytext);
}

%%

int main(int argc, char **argv) {
    if (argc > 1) {
        FILE *fp = fopen(argv[1], "r");
        if (!fp) {
            perror("File error");
            return 1;
        }
        yyin = fp;
    }
    yylex();
    return 0;
}
