Calculadora Científica con Flex y Bison

Este proyecto consiste en el desarrollo de una calculadora científica implementada utilizando las herramientas Flex y Bison en lenguaje C.

El sistema permite realizar operaciones matemáticas básicas y avanzadas mediante el uso de un analizador léxico (lexer) y un analizador sintáctico (parser), simulando el funcionamiento interno de un compilador.

El lexer, desarrollado con Flex, se encarga de reconocer los diferentes elementos de entrada como números, operadores, funciones matemáticas, palabras reservadas y símbolos especiales.

Por otro lado, el parser, desarrollado con Bison, analiza la estructura de las expresiones matemáticas y ejecuta las operaciones correspondientes respetando la precedencia y jerarquía de operadores.

La calculadora incluye:
- Operaciones aritméticas básicas
- Funciones trigonométricas
- Funciones logarítmicas
- Operaciones estadísticas
- Manejo de variables
- Historial de operaciones
- Operaciones con matrices 2x2
- Validaciones de errores matemáticos

El proyecto fue realizado de forma modular utilizando múltiples archivos .c y .h

OPERACIONES DISPONIBLES
Cientificas         Estadisticas        Matrices
+                   promedio()          det()
-                   varianza()          suma()
*                   desviacion()        resta()
/                                       mult()
^                                       trans()
sqrt()
sin()
cos()
tan()
log()
ln()
!

EJEMPLOS

2+3*4               promedio(1,2,3,4,5)     det([[1,2],[3,4]])
(5+2)^2             varianza(1,2,3,4,5)     suma([[1,2],[3,4]], [[5,6],[7,8]])
10/2                desviacion(1,2,3,4,5)   resta([[5,6],[7,8]], [[1,2],[3,4]])
2+3*4                                       mult([[1,2],[3,4]], [[5,6],[7,8]])
(5+2)^2                                     trans([[1,2],[3,4]])
10/2
sin(30)
cos(60)
tan(45)
sqrt(25)
log(100)
ln(2.71)
5!
7!
x = 10
x + 5
x * 2