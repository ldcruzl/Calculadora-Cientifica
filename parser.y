%{
#include <stdio.h>
#include <stdlib.h>
#include <math.h>
#include <string.h>
#include "variables.h"
#include "historial.h"
#include "matrices.h"

Matriz2x2 matrizTemp;
Matriz2x2 matrizA;
Matriz2x2 matrizB;

// Declaraciones necesarias
int yylex(void);
void yyerror(const char *s);

double factorial(double n) {

      if(n<0)
            return 0;
      
      double result = 1;

      for(int i=1; i<=(int)n; i++){
            result *= i;
      }

      return result;
}

double valores[100];
int totalValores = 0;

double calcularPromedio() {

    double suma = 0;

    for(int i = 0; i < totalValores; i++) {
        suma += valores[i];
    }

    return suma / totalValores;
}

double calcularVarianza() {
      double promedio = calcularPromedio();
      double suma=0;

      for(int i=0; i<totalValores; i++) {
            suma += pow(valores[i] - promedio, 2);
      }

      return suma/totalValores;
}

double calcularDesviacion() {
      return sqrt(calcularVarianza());
}


%}


/* ========= UNION ========= */

%union {
    double num;
    char id[50];
}


/* ========= TOKENS ========= */

%token <num> NUM

%token SIN COS TAN
%token SQRT LOG LN EXP

%token PI E

%token MAS MENOS MULT DIV POW MOD

%token PARI PARD

%token ASSIGN

%token <id> ID

%token FACT

%token PROMEDIO
%token COMA

%token VARIANZA
%token DESVIACION

%token HISTORIAL

%token DET
%token CORI
%token CORD
%token SUMA
%token MULTMAT
%token RESTAMAT
%token TRANS

/* ========= TIPOS ========= */

%type <num> expr

/* ========= PRECEDENCIA ========= */

%left MAS MENOS
%left MULT DIV MOD
%left POW
%right FACT
%right UMINUS

%%

/* ========= INICIO ========= */

input:
      input line
    |
;

/* ========= LÍNEAS ========= */

line:
      expr '\n' {
            printf("Resultado = %lf\n", $1);
            guardarHistorial($1);
      }
      | ID ASSIGN expr '\n'{
        setVariable($1, $3);
        printf("%s = %lf\n", $1, $3);
      }
      | HISTORIAL '\n' {
            mostrarHistorial();
      }

;

/**/

args:
      expr {
            valores[0] = $1;
            totalValores = 1;
      }
      | args COMA expr {
            valores[totalValores] = $3;
            totalValores++;
      }
;

matriz:

CORI
CORI expr COMA expr CORD
COMA
CORI expr COMA expr CORD
CORD

{
      matrizTemp.m[0][0] = $3;
      matrizTemp.m[0][1] = $5;

      matrizTemp.m[1][0] = $9;
      matrizTemp.m[1][1] = $11;
}
;

matrizA_rule:

CORI
CORI expr COMA expr CORD
COMA
CORI expr COMA expr CORD
CORD

{

      matrizA.m[0][0] = $3;
      matrizA.m[0][1] = $5;

      matrizA.m[1][0] = $9;
      matrizA.m[1][1] = $11;
}
;

matrizB_rule:

CORI
CORI expr COMA expr CORD
COMA
CORI expr COMA expr CORD
CORD

{

      matrizB.m[0][0] = $3;
      matrizB.m[0][1] = $5;

      matrizB.m[1][0] = $9;
      matrizB.m[1][1] = $11;
}
;

/* ========= EXPRESIONES ========= */

expr:

      expr MAS expr {
            $$ = $1 + $3;
      }

      | expr MENOS expr {
            $$ = $1 - $3;
      }

      | expr MULT expr {
            $$ = $1 * $3;
      }

      | expr DIV expr {
            if($3 == 0) {
                  printf("\033[1;31m");
                  printf("Error: division entre cero\n");
                  printf("\033[0m");

                  $$ = 0;
            }else{
                  $$ = $1 / $3;
            }
      }

      | expr POW expr {
            $$ = pow($1, $3);
      }

      | expr MOD expr {
                  $$ = fmod($1, $3);
            }
      | ID {
            $$ = getVariable($1);
      }
      | PROMEDIO PARI args PARD {
            $$ = calcularPromedio();
      }

      | VARIANZA PARI args PARD {
            $$ = calcularVarianza();
      }

      | DESVIACION PARI args PARD {
            $$ = calcularDesviacion();
      }

      | DET PARI matriz PARD {
            $$ = determinante(matrizTemp);
      }

      | MULTMAT PARI matrizA_rule COMA matrizB_rule PARD {

            Matriz2x2 r;
            r = multiplicarMatrices(matrizA, matrizB);
            imprimirMatriz(r);
            $$ = 0;
      }

      | RESTAMAT PARI matrizA_rule COMA matrizB_rule PARD {

            Matriz2x2 r;
            r = restaMatrices(matrizA, matrizB);
            imprimirMatriz(r);
            $$ = 0;
      }

      | TRANS PARI matriz PARD {

            Matriz2x2 r;
            r = transpuesta(matrizTemp);
            imprimirMatriz(r);
            $$ = 0;
      }

/* ========= FUNCIONES ========= */

      | SIN PARI expr PARD {
            $$ = sin($3 * M_PI/180.0);
      }

      | COS PARI expr PARD {
            $$ = cos($3 * M_PI/180.0);
      }

      | TAN PARI expr PARD {
            $$ = tan($3 * M_PI/180.0);
      }

      | SQRT PARI expr PARD {
            if($3 < 0){
                  printf("\033[1;31m");
                  printf("Error: raiz negativa\n");
                  printf("\033[0m");

                  $$ = 0;
            }else{
                  $$ = sqrt($3);
            }
      }

      | LOG PARI expr PARD {
            $$ = log10($3);
      }

      | LN PARI expr PARD {
            $$ = log($3);
      }

      | EXP PARI expr PARD {
            $$ = exp($3);
      }

      | expr FACT {
            $$ = factorial($1);
      }

      | SUMA PARI matrizA_rule COMA matrizB_rule PARD {
            Matriz2x2 r;

            r = sumaMatrices(matrizA, matrizB);

            imprimirMatriz(r);

            $$ = 0;
      }

/* ========= CONSTANTES ========= */

      | PI {
            $$ = M_PI;
      }

      | E {
            $$ = M_E;
      }

/* ========= PARÉNTESIS ========= */

      | PARI expr PARD {
            $$ = $2;
      }

/* ========= NÚMEROS ========= */
      | MENOS expr %prec UMINUS {
            $$ = -$2;
      }

      | NUM {
            $$ = $1;
      }

;

%%

/* ========= ERRORES ========= */

void yyerror(const char *s) {
    printf("Error sintactico: %s\n", s);
}

/* ========= MAIN ========= */
int main() {
      printf("\033[1;34m");
      printf("=======================================\n");
      printf("  CALCULADORA CIENTIFICA FLEX/BISON   \n");
      printf("=======================================\n");
      printf("\033[0m");


      printf("FUNCIONES MATEMATICAS:\n");
      printf("- sin(x)\n");
      printf("- cos(x)\n");
      printf("- tan(x)\n");
      printf("- sqrt(x)\n");
      printf("- log(x)\n");
      printf("- ln(x)\n");
      printf("- exp(x)\n");
      printf("FUNCIONES ESTADISTICAS: \n");
      printf("- promedio(,,,)\n");
      printf("- varianza(,,,)\n");
      printf("- desviacion(,,,)\n");

      printf("\nIngrese expresiones:\n");
      printf(">> ");

      yyparse();

      return 0;
}
