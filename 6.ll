%{
#include<stdio.h>
extern FILE* yyin;
extern FILE* yyout;
%}

%%
[ \t\n]+ {fprintf(yyout," ");}

. {fprintf(yyout,"%s",yytext);}
%%

int yywrap(){
    return 1;
}

int main(){
    yyin=fopen("input.txt","r");
    if(yyin == NULL){
        perror("Error opening input file.");
        return 1;
    }

    yyout=fopen("output.txt","w");
    if(yyout == NULL){
        perror("Error output input file.");
        return 1;
    }
    yylex();
    return 0;
}