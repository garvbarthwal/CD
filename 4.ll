%{
#include<stdio.h>
extern FILE* yyin;
extern FILE* yyout;
%}

KEYWORD (int|float|long|double|char|if|else|for|while|return|switch)
OPERATOR (\+\+|\-\-|\+|\-|\*|\/|\^|&&|\|\||\!\=|\=\=|\>\=|\<\=|\=|\!|\||\&|\>|\<)
SEPARATOR (\(|\)|\{|\}|,|;)
IDENTIFIER [a-zA-Z_][a-zA-Z0-9_]*

%%
{KEYWORD} {fprintf(yyout,"Keyword: %s\n",yytext);}
{OPERATOR} {fprintf(yyout,"Operator: %s\n",yytext);}
{SEPARATOR} {fprintf(yyout,"Separator: %s\n",yytext);}
{IDENTIFIER} {fprintf(yyout,"Identifier: %s\n",yytext);}
[ \t\n]+ {;}
%%

int yywrap(){
    return 1;
}

int main(){

    yyin=fopen("input.c","r");
    if(yyin == NULL){
        perror("Error opening input file.");
        return 1;
    }

    yyout=fopen("output.txt","w");
    if(yyout ==NULL){
        perror("Error output input file.");
        return 1;
    }
    yylex();
    return 0;
}