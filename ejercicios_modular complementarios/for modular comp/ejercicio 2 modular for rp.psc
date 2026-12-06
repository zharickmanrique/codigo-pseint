// Crea un programa que registre el valor de las ventas realizadas por un vendedor durante 7 días. Al finalizar, deberá mostrar el total vendido y el promedio diario.

Funcion valorventas <- ingresar_venta(i)
    Definir valorventas Como Real;
    Escribir "ingrese el valor de la venta " + ConvertirATexto(i);
    Leer valorventas;
FinFuncion

Funcion totalvendido <- calcular_totalvendido(totalvendido, valorventas)
    totalvendido <- totalvendido + valorventas;
FinFuncion

Funcion promedio <- calcular_promedio(totalvendido)
    Definir promedio Como Real;
    promedio <- totalvendido / 7;
FinFuncion

Funcion mostrar_resultados(totalvendido, promedio)
    Escribir "el total vendido es: " + ConvertirATexto(totalvendido);
    Escribir "promedio diario de ventas: " + ConvertirATexto(promedio);
FinFuncion

Algoritmo ventas_semanales
    Definir i Como Entero
    Para i <- 1 Hasta 7 Con Paso 1 Hacer
        valorventas <- ingresar_venta(i);
        totalvendido <- calcular_totalvendido(totalvendido, valorventas);
    FinPara
    promedio <- calcular_promedio(totalvendido);
    mostrar_resultados(totalvendido, promedio);
	
FinAlgoritmo