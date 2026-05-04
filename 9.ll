%{
#include<stdio.h>
int state=0;
%}

%%
a {
    if(state == 0) state=1;
    else if(state == 1) state=0;
    else if(state == 2) state=3;
    else if(state == 3) state=2;
}
b {
    if(state == 0) state=3;
    else if(state == 1) state=2;
    else if(state == 2) state=1;
    else if(state == 3) state=0;
}

\n {
    if(state == 0) printf("String Accepted!");
    else printf("String not Accepted");
    return 0;
}
%%

int yywrap(){
    return 1;
}

int main(){
    printf("Enter a string: ");
    yylex();
    return 0;
}