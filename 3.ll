%{
#include<stdio.h>
%}

%%
[0-9]+"."[0-9]+ {printf("Float value %s\n",yytext);}
[0-9]+  {printf("Integer value %s\n",yytext);}
\n {return 0;}
%%

int yywrap(){
    return 1;
}

int main(){
    yylex();
    return 0;
}