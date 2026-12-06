//Crea un programa que solicite al usuario un número entero positivo. Utiliza un bucle Para para recorrer todos los números desde el 1 hasta el número ingresado. Al finalizar, muestra la secuencia de números y la suma total de todos ellos.

Funcion num <- ingresar_numero
    Definir num Como Entero;
    Escribir "ingrese un numero entero positivo";
    Leer num;
FinFuncion

Funcion suma <- calcular_suma(suma, i)
    suma <- suma + i;
FinFuncion

Funcion mostrar_numero(i)
    Escribir "Numero: " + ConvertirATexto(i);
FinFuncion

Funcion mostrar_suma(suma)
    Escribir "suma total: " + ConvertirATexto(suma);
FinFuncion

Algoritmo secuencia_suma
    Definir i como entero;
    num <- ingresar_numero();
	
    Para i <- 1 Hasta num Con Paso 1 Hacer
        mostrar_numero(i);
        suma <- calcular_suma(suma, i);
    FinPara
    mostrar_suma(suma);
	
FinAlgoritmo