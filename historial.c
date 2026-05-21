#include <stdio.h>

#define MAX_HISTORIAL 100

double historial[MAX_HISTORIAL];

int totalHistorial = 0;

/* guardar resultado */

void guardarHistorial(double resultado) {

    if(totalHistorial < MAX_HISTORIAL) {

        historial[totalHistorial] = resultado;

        totalHistorial++;
    }
}

/* mostrar historial */

void mostrarHistorial() {

    printf("\033[1;33m");
    printf("\n===== HISTORIAL =====\n");
    printf("\033[0m");

    for(int i = 0; i < totalHistorial; i++) {

        printf("%d -> %lf\n", i + 1, historial[i]);
    }

    printf("\033[1;33m");
    printf("=====================\n");
    printf("\033[0m");
}
