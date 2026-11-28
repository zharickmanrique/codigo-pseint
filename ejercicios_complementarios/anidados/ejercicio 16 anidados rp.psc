Algoritmo ejercicio_16
	// Desarrolla un programa que permita registrar el equipaje de 10 pasajeros. Para cada pasajero, muestra un menú con las opciones: equipaje de mano, maleta pequeña y maleta grande. Utiliza Segun para establecer el límite de peso correspondiente a cada tipo. Solicita el peso del equipaje y utiliza Si/Sino para determinar si cumple con el límite permitido. Al finalizar, muestra cuántos equipajes fueron aceptados y rechazados.
	Definir tipo Como Caracter;
	Definir peso, limite Como Real;
	Definir aceptados, rechazados, i Como Entero;

	Para i<-1 Hasta 10 Con Paso 1 Hacer
		Escribir "ingrese el tipo de equipaje (M=mano, P=maleta pequeña, G=maleta grande)";
		Leer tipo;
		
		Segun tipo Hacer
			caso "M":
				limite<-10;
			caso "P":
				limite<-20;
			caso "G":
				limite<-30;
		FinSegun
		
		Escribir "ingrese el peso del equipaje en kg";
		Leer peso;
		
		Si peso <= limite Entonces
			Escribir "equipaje aceptado";
			aceptados<-aceptados + 1;
		Sino
			Escribir "equipaje rechazado";
			rechazados<-rechazados + 1;
		FinSi
	FinPara
	
	Escribir "equipajes aceptados:" + ConvertirATexto(aceptados);
	Escribir "equipajes rechazados:" + ConvertirATexto(rechazados);
FinAlgoritmo
