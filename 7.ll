%{
#include<stdio.h>
extern FILE* yyin;
extern FILE* yyout;
%}
SINGLE \/\/.* 
MULTI \/\*(.|\n)*\*\/  
%%
{SINGLE} {;}
{MULTI} {;}
. {fprintf(yyout,"%s",yytext);}
%%

int yywrap(){
    return 1;
}

int main(){
    yyin=fopen("in.c","r");
    if(yyin == NULL){
        perror("Error opening input file.");
        return 1;
    }

    yyout=fopen("out.c","w");
    if(yyout == NULL){
        perror("Error output input file.");
        return 1;
    }
    yylex();
    return 0;
}