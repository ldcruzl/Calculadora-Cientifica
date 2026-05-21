#ifndef VARIABLES_H
#define VARIABLES_H

typedef struct {
    char name[50];
    double value;
} Variable;

void setVariable(char *name, double value);

double getVariable(char *name);

#endif