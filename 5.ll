%{
#include<stdio.h>
extern FILE* yyin;
extern FILE* yyout;
int ch=0,words=0,ws=0,nl=0;
%}

%%
[a-zA-Z]+ {words++;ch+=yyleng;}  * + 
[ \t]     {sc++;}
\n        {nl++;}
.         {ch++;}
%%

int yywrap(){
    return 1;
}

int main(){
    yyin=fopen("input.txt","r");
    if(yyin == NULL){
        perror("Error opening input file");
        return 1;
    }

    yyout=fopen("output.txt","w");
    if(yyout == NULL){
        perror("Error opening output file");
        return 1;
    }
    yylex();
    fprintf(yyout,"Total Characters: %d\n",ch);
    fprintf(yyout,"Total words: %d\n",words);
    fprintf(yyout,"Total whitespaces: %d\n",ws);
    fprintf(yyout,"Total newlines: %d\n",nl);
    
    fclose(yyin);
    fclose(yyout);
    return 0;
}