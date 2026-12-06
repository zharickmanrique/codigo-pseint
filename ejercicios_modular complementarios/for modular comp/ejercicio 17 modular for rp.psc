// Crea un programa que recorra los números del 1 al 100 y muestre por separado los números pares y los impares
// MOD es un operador que permite obtener el residuo o sobrante de una division

Funcion pares <- calcular_pares(pares, i)
    pares <- pares + ConvertirATexto(i) + " ";
FinFuncion

Funcion impares <- calcular_impares(impares, i)
    impares <- impares + ConvertirATexto(i) + " ";
FinFuncion

Funcion mostrar_pares(pares)
    Escribir "numeros pares:";
    Escribir pares;
FinFuncion

Funcion mostrar_impares(impares)
    Escribir "numeros impares:";
    Escribir impares;
FinFuncion

Algoritmo numeros_pares_impares
    Definir i Como Entero;
    Definir pares, impares Como Caracter;
	
    pares <- " ";
    impares <- " ";
	
    Para i <- 1 Hasta 100 Hacer
        Si i MOD 2 = 0 Entonces
            pares <- calcular_pares(pares, i);
        SiNo
            impares <- calcular_impares(impares, i);
        FinSi
    FinPara
	
    mostrar_pares(pares);
    mostrar_impares(impares);
FinAlgoritmo