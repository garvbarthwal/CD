%{
#include<stdio.h>
int flag=0;
%}

%%
[a-zA-Z_][a-zA-Z0-9_]*  {printf("%s", yytext);}
\n                       { return 0; }
. {printf("%s", yytext);flag=1;}
%%

int yywrap(){
    return 1;
}

int main(){
    yylex();
    if(flag == 0) printf(" is a valid identifier.");
    else printf("is not a valid identifier"); 
    return 0;
}