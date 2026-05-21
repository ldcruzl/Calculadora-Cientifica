#include <stdio.h>
#include <string.h>
#include "variables.h"

#define MAX_VARIABLES 100

Variable variables[MAX_VARIABLES];

int varCount = 0;

/* guardar variable */

void setVariable(char *name, double value) {

    for(int i = 0; i < varCount; i++) {

        if(strcmp(variables[i].name, name) == 0) {

            variables[i].value = value;
            return;
        }
    }

    strcpy(variables[varCount].name, name);

    variables[varCount].value = value;

    varCount++;
}

/* obtener variable */

double getVariable(char *name) {

    for(int i = 0; i < varCount; i++) {

        if(strcmp(variables[i].name, name) == 0) {

            return variables[i].value;
        }
    }

    printf("Variable no definida: %s\n", name);

    return 0;
}
