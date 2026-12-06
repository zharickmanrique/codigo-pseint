// Desarrolla un programa que solicite 5 números enteros positivos y calcule su factorial utilizando el bucle Para.

Funcion numer <- ingresar_numero(i)
    Definir numer Como Entero;
    Escribir "ingrese un numero entero positivo " + ConvertirATexto(i);
    Leer numer;
FinFuncion

Funcion factorial <- calcular_factorial(numer)
    Definir factorial, j Como Entero;
    factorial <- 1;
	
    Para j <- 1 Hasta numer Con Paso 1 Hacer
        factorial <- factorial * j;
    FinPara
FinFuncion

Funcion mostrar_resultado(numer, factorial)
    Escribir "el factorial de ", numer, " es: ", factorial;
FinFuncion

Algoritmo factorial_numeros
    Definir i Como Entero;
	
    Para i <- 1 Hasta 5 Con Paso 1 Hacer
        numer <- ingresar_numero(i);
        factorial <- calcular_factorial(numer);
        mostrar_resultado(numer, factorial);
    FinPara
	
FinAlgoritmo
