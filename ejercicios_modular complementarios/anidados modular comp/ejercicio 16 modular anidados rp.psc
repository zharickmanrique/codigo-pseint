// Desarrolla un programa que permita registrar el equipaje de 10 pasajeros. Para cada pasajero, muestra un menú con las opciones: equipaje de mano, maleta pequeña y maleta grande. Utiliza Segun para establecer el límite de peso correspondiente a cada tipo. Solicita el peso del equipaje y utiliza Si/Sino para determinar si cumple con el límite permitido. Al finalizar, muestra cuántos equipajes fueron aceptados y rechazados.

Funcion tipo <- elegir_tipo
	Definir tipo Como Caracter;
	Escribir "ingrese el tipo de equipaje (M=mano, P=maleta pequeña, G=maleta grande)";
	Leer tipo;
Fin Funcion

Funcion limite <- calcular_limite(limite, tipo)
	Segun tipo Hacer
		caso "M":
			limite <- 10;
		caso "P":
			limite <- 20;
		caso "G":
			limite <- 30;
	FinSegun
FinFuncion

Funcion peso <- ingresar_peso
	Definir peso Como Real;
	Escribir "ingrese el peso del equipaje en kg";
	Leer peso;
FinFuncion

Funcion aceptados <- calcular_aceptados(aceptados)
	aceptados <- aceptados + 1;
FinFuncion

Funcion rechazados <- calcular_rechazados(rechazados)
	rechazados <- rechazados + 1;
FinFuncion

Funcion mostrar_resultados(aceptados, rechazados)
	Escribir "equipajes aceptados:" + ConvertirATexto(aceptados);
	Escribir "equipajes rechazados:" + ConvertirATexto(rechazados);
FinFuncion

Algoritmo equipajes
	Definir i Como Entero
	Para i<-1 Hasta 10 Con Paso 1 Hacer
		tipo <- elegir_tipo();
		
		limite <- calcular_limite(limite, tipo);
		
		peso <- ingresar_peso();
		
		Si peso <= limite Entonces
			Escribir "equipaje aceptado";
			aceptados <- calcular_aceptados(aceptados);
		Sino
			Escribir "equipaje rechazado";
			rechazados <- calcular_rechazados(rechazados);
		FinSi
	FinPara
	
	mostrar_resultados(aceptados, rechazados);
	
FinAlgoritmo
