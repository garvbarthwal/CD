%{
#include<stdio.h>
int nl=0,tb=0,sp=0,di=0,lc=0,uc=0,oc=0;
%}

%%
\n {nl++;}
\t {tb++;}
" " {sp++;}
[0-9] {di++;}
[a-z] {lc++;}
[A-Z] {uc++;}
.     {oc++;}
%%

int yywrap(){
    return 1;
}

int main(){
    yylex();
    printf("New lines %d\n",nl);
    printf("Tabs %d\n",tb);
    printf("Spaces %d\n",sp);
    printf("Digits %d\n",di);
    printf("LowerCase %d\n",lc);
    printf("UpperCase%d\n",uc);
    printf("Other Characters %d",oc);

    return 0;
}