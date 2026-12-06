// Desarrolla un programa que solicite cuánto dinero ahorra una persona cada semana durante 12 semanas. Al finalizar, deberá mostrar el ahorro acumulado.

Funcion ahorro <- ingresar_ahorro
	Definir ahorro Como Real;
	Escribir " ingrese el dinero ahorrado";
	Leer ahorro;
Fin Funcion

Funcion ahorroacumulado <- calcular_ahorrroacumulado(ahorroacumulado, ahorro)
	ahorroacumulado <- ahorroacumulado + ahorro;
FinFuncion

Funcion mostrar_ahorroacumulado(ahorroacumulado)
	Escribir "el ahorro acumulado es de: $ " + ConvertirATexto(ahorroacumulado);
FinFuncion

Algoritmo ahorros
	Definir i Como Entero
	Para i<-1 Hasta 12 Con Paso 1 Hacer
		ahorro <- ingresar_ahorro();
		ahorroacumulado <- calcular_ahorrroacumulado(ahorroacumulado, ahorro);
	Fin Para
	
	mostrar_ahorroacumulado(ahorroacumulado);
FinAlgoritmo
