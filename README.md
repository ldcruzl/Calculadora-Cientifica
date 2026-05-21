# Calculadora Científica con Flex y Bison

## Descripción

Este proyecto consiste en el desarrollo de una calculadora científica implementada utilizando las herramientas **Flex** y **Bison** en lenguaje **C**.

El sistema permite realizar operaciones matemáticas básicas y avanzadas mediante el uso de un analizador léxico (**lexer**) y un analizador sintáctico (**parser**), simulando el funcionamiento interno de un compilador.

El lexer, desarrollado con Flex, se encarga de reconocer números, operadores, funciones matemáticas, palabras reservadas y símbolos especiales.

Por otro lado, el parser, desarrollado con Bison, analiza la estructura de las expresiones matemáticas y ejecuta las operaciones correspondientes respetando la precedencia y jerarquía de operadores.

---

# Características

- Operaciones aritméticas básicas
- Funciones trigonométricas
- Funciones logarítmicas
- Operaciones estadísticas
- Manejo de variables
- Historial de operaciones
- Operaciones con matrices 2x2
- Validaciones de errores matemáticos

---

# Estructura del Proyecto

```text
lexer.l
parser.y

variables.c
variables.h

historial.c
historial.h

matrices.c
matrices.h
```

---

# Compilación

```bash
bison -d parser.y
flex lexer.l
gcc parser.tab.c lex.yy.c variables.c historial.c matrices.c -lm -o calculadora.exe
```

---

# Ejecución

```bash
.\calculadora.exe
```

---

# Operaciones Disponibles

## Operaciones Científicas

```text
+
-
*
/
^
sqrt()
sin()
cos()
tan()
log()
ln()
factorial (!)
```

---

## Operaciones Estadísticas

```text
promedio()
varianza()
desviacion()
```

---

## Operaciones con Matrices

```text
det()
suma()
resta()
mult()
trans()
```

---

# Ejemplos

## Operaciones Básicas

```text
2+3*4
(5+2)^2
10/2
```

---

## Funciones Científicas

```text
sin(30)
cos(60)
tan(45)
sqrt(25)
log(100)
ln(2.71)
```

---

## Factorial

```text
5!
7!
```

---

## Variables

```text
x = 10
x + 5
x * 2
```

---

## Estadística

```text
promedio(1,2,3,4,5)

varianza(1,2,3,4,5)

desviacion(1,2,3,4,5)
```

---

## Matrices

### Determinante

```text
det([[1,2],[3,4]])
```

### Suma

```text
suma([[1,2],[3,4]], [[5,6],[7,8]])
```

### Resta

```text
resta([[5,6],[7,8]], [[1,2],[3,4]])
```

### Multiplicación

```text
mult([[1,2],[3,4]], [[5,6],[7,8]])
```

### Transpuesta

```text
trans([[1,2],[3,4]])
```

---

# Validaciones

## División entre cero

```text
10/0
```

Resultado:

```text
Error: división entre cero
```

---

## Raíz negativa

```text
sqrt(-9)
```

Resultado:

```text
Error: raíz negativa
```

---

# Tecnologías Utilizadas

- Lenguaje C
- Flex
- Bison
- GCC
- Git y GitHub

---

# Autor

Proyecto desarrollado con Flex y Bison como parte del curso de Compiladores.