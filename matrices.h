#ifndef MATRICES_H
#define MATRICES_H

/* estructura matriz 2x2 */

typedef struct{

    double m[2][2];

}
Matriz2x2;

/* operaciones */

Matriz2x2 sumaMatrices(Matriz2x2 a, Matriz2x2 b);

double determinante(Matriz2x2 a);

void imprimirMatriz(Matriz2x2 a);

Matriz2x2 multiplicarMatrices(Matriz2x2 a, Matriz2x2 b);

Matriz2x2 restaMatrices(Matriz2x2 a, Matriz2x2 b);

Matriz2x2 transpuesta(Matriz2x2 a);

#endif