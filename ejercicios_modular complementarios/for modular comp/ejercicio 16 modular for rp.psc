// Crea un programa que solicite al usuario un número entero positivo. Utiliza un bucle Para para recorrer los números desde el 1 hasta el número ingresado. Para cada número, calcula su cuadrado y su cubo. Al finalizar, muestra una tabla con cada número, su cuadrado y su cubo.

Funcion num <- ingresar_numero
    Definir num Como Entero;
    Escribir "ingrese un numero entero positivo:";
    Leer num;
FinFuncion

Funcion cuadrado <- calcular_cuadrado(i)
    Definir cuadrado Como Entero;
    cuadrado <- i ^ 2;
FinFuncion

Funcion cubo <- calcular_cubo(i)
    Definir cubo Como Entero;
    cubo <- i ^ 3;
FinFuncion

Funcion mostrar_resultados(i, cuadrado, cubo)
    Escribir "Numero:" + ConvertirATexto(i);
    Escribir "Cuadrado: " + ConvertirATexto(cuadrado);
    Escribir "Cubo: " + ConvertirATexto(cubo);
FinFuncion

Algoritmo tabla_cuadrados_cubos
    Definir i Como Entero;
	
    num <- ingresar_numero();
	
    Para i <- 1 Hasta num Con Paso 1 Hacer
        cuadrado <- calcular_cuadrado(i);
        cubo <- calcular_cubo(i);
        mostrar_resultados(i, cuadrado, cubo);
    FinPara
FinAlgoritmo