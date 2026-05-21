%{
#include "parser.tab.h"
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
%}

%%


"sin"           { return SIN; }
"cos"           { return COS; }
"tan"           { return TAN; }

"sqrt"          { return SQRT; }

"log"           { return LOG; }
"ln"            { return LN; }

"exp"           { return EXP; }


"pi"            { return PI; }
"e"             { return E; }


"+"             { return MAS; }
"-"             { return MENOS; }
"*"             { return MULT; }
"/"             { return DIV; }

"^"             { return POW; }
"%"             { return MOD; }

"="             { return ASSIGN; }


"("             { return PARI; }
")"             { return PARD; }
"!"             { return FACT; }
"promedio"      { return PROMEDIO; }
","             { return COMA; }
"varianza"      { return VARIANZA; }
"desviacion"    { return DESVIACION; }
"historial"     { return HISTORIAL; }

"det"           { return DET; }
"["             { return CORI; }
"]"             { return CORD; }   
"suma"          { return SUMA; }
"mult"          { return MULTMAT; }
"resta"         { return RESTAMAT; }
"trans"         { return TRANS; }

[0-9]+(\.[0-9]+)? {
    yylval.num = atof(yytext);
    return NUM;
}


[a-zA-Z_][a-zA-Z0-9_]* {
    strcpy(yylval.id, yytext);
    return ID;
}


[ \t]          ;


\n              { return '\n'; }


. {
    printf("Caracter invalido: %s\n", yytext);
}

%%

int yywrap() {
    return 1;
}
