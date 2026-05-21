#include <stdio.h>
#include "matrices.h"

/* suma */
Matriz2x2 sumaMatrices(Matriz2x2 a, Matriz2x2 b){
    Matriz2x2 r;
    for(int i=0; i<2; i++){
        for(int j=0; j<2; j++){
            r.m[i][j] = a.m[i][j] + b.m[i][j];
        }
    }

    return r;
}

/* determinante */
double determinante(Matriz2x2 a){

    return (a.m[0][0] * a.m[1][1]) - (a.m[0][1] * a.m[1][0]);
}

/* imprimir */
void imprimirMatriz(Matriz2x2 a){

    printf("\n");

    for(int i=0; i<2; i++){

        printf("[ ");

        for(int j=0; j<2; j++){

            printf("%lf ", a.m[i][j]);
        }

        printf("]\n");
    }
}

Matriz2x2 multiplicarMatrices(Matriz2x2 a, Matriz2x2 b){

    Matriz2x2 r;

    for(int i=0; i<2; i++){

        for(int j=0; j<2; j++){

            r.m[i][j] = 0;

            for(int k=0; k<2; k++){

                r.m[i][j] += a.m[i][k] * b.m[k][j];
            }
        }
    }

    return r;
}

Matriz2x2 restaMatrices(Matriz2x2 a, Matriz2x2 b){

    Matriz2x2 r;

    for(int i=0; i<2; i++){

        for(int j=0; j<2; j++){

            r.m[i][j] = a.m[i][j] - b.m[i][j];
        }
    }

    return r;
}

Matriz2x2 transpuesta(Matriz2x2 a){

    Matriz2x2 r;

    for(int i=0; i<2; i++){

        for(int j=0; j<2; j++){

            r.m[i][j] = a.m[j][i];
        }
    }

    return r;
}