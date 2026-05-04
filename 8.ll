%{
#include<stdio.h>
extern FILE* yyin;
extern FILE* yyout;
%}
TAG  \<[a-zA-Z]+\>
%%
{TAG} {fprintf(yyout,"%s\n",yytext);}
.|\n {;}
%%

int yywrap(){
    return 1;
}

int main(){
    yyin=fopen("in.html","r");
    if(yyin == NULL){
        perror("Error opening input file.");
        return 1;
    }

    yyout=fopen("o.txt","w");
    if(yyout == NULL){
        perror("Error output input file.");
        return 1;
    }
    yylex();
    return 0;
}