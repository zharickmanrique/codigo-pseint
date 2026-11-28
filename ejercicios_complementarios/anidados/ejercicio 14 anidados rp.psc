Algoritmo ejercicio_14
	// Desarrolla un programa que permita revisar 5 piezas fabricadas en una industria. Para cada pieza, muestra un menú con las opciones: tornillo, tuerca, engranaje y eje. Utiliza Segun para identificar el tipo de pieza y solicitar su medida. Utiliza Si/Sino para determinar si cumple con las medidas establecidas para cada tipo. Al finalizar, muestra cuántas piezas fueron aprobadas y rechazadas.
	Definir pieza Como Caracter;
	Definir aprobadas, rechazadas, i Como Entero;
	Definir medidas, medidaestablecida Como Real;
	
	Para i<-1 Hasta 5 Con Paso 1 Hacer
		Escribir "Ingrese el tipo de pieza que deseas revisar(T=tornillo, U=tuerca, G=engranaje, E=eje)";
		Leer pieza;
		Segun pieza Hacer;
			caso "T":
				medidaestablecida<-4;
				
			caso "U":
				medidaestablecida<-2;
				
			caso "G":
				medidaestablecida<-5;
				
			caso "E":
				medidaestablecida<-8;
			De Otro Modo:
				Escribir " tipo de pieza invalida";
		FinSegun
		
		Escribir " ingrese la medida de la pieza";
		Leer medidas ;
		
		Si medidas = medidaestablecida Entonces
			Escribir "pieza aprobada";
			aprobadas<-aprobadas + 1;
		Sino
			Escribir "pieza rechazada";
			rechazadas<-rechazadas + 1;
		FinSi
	FinPara
	
	Escribir "piezas aprobadas:" + ConvertirATexto(aprobadas);
	Escribir "piezas rechazadas:" + ConvertirATexto(rechazadas);
FinAlgoritmo
