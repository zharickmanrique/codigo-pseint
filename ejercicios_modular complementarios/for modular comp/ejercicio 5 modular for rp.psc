// Crea un programa que permita registrar la temperatura de 7 días. Al finalizar, deberá mostrar la temperatura más alta, la más baja y el promedio.

Funcion temperatura <- ingresar_temperatura(i)
	Definir temperatura Como Real;
	Escribir " ingrese la temperatura del dia:" + ConvertirATexto(i);
	Leer temperatura;
Fin Funcion

Funcion totaltemp <- calcular_totaltemp(totaltemp, temperatura)
	totaltemp <- totaltemp + temperatura;
FinFuncion

Funcion validar_temperatura(temperatura)
	Si temperatura < 30 Entonces
		Escribir " temperatura baja";
	SiNo
		Escribir " temperatura alta";
	Fin Si
FinFuncion

Funcion promedio <- calcular_promedio(totaltemp)
	promedio <- totaltemp / 7;
FinFuncion

Funcion mostrar_resultados(totaltemp, promedio)
	Escribir " total de temperaturas:" + ConvertirATexto(totaltemp);
	Escribir " temperatura promedio:" + ConvertirATexto(promedio);
FinFuncion

Algoritmo registro_temperaturas
	Definir i Como Entero;
	Para i<-1 Hasta 7 Con Paso 1 Hacer
		temperatura <- ingresar_temperatura(i);
		totaltemp <- calcular_totaltemp(totaltemp, temperatura);
		validar_temperatura(temperatura);
	Fin Para
	promedio <- calcular_promedio(totaltemp);
	mostrar_resultados(totaltemp, promedio);
	
FinAlgoritmo
