// Desarrolla un programa que solicite un número al usuario y muestre su tabla de multiplicar desde el 1 hasta el 12.

Funcion num <- ingresar_numero
    Definir num Como Entero;
    Escribir "ingrese un numero";
    Leer num;
FinFuncion

Funcion resultado <- calcular_multiplicacion(num, i)
    Definir resultado Como Entero;
    resultado <- num * i;
FinFuncion

Funcion mostrar_resultado(num, i, resultado)
    Escribir num, " x ", i, " = ", ConvertirATexto(resultado);
FinFuncion

Funcion mostrar_tabla(num)
	Escribir "tabla de multiplicar del numero:" + ConvertirATexto(num);
FinFuncion

Algoritmo tabla_multiplicar
	Definir i Como Entero
    num <- ingresar_numero();
    mostrar_tabla(num);
	
    Para i <- 1 Hasta 12 Con Paso 1 Hacer
        resultado <- calcular_multiplicacion(num, i);
        mostrar_resultado(num, i, resultado);
    FinPara
	
FinAlgoritmo
