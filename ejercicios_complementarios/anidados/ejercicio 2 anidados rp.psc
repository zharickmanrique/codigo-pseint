Algoritmo ejercicio_2
	// Desarrolla un programa que permita registrar 10 residuos. Para cada uno, solicita su peso y muestra un menú para seleccionar su tipo: plástico, papel, vidrio u orgánico. Utiliza Segun para identificar el tipo de residuo y Si/Sino para determinar si puede ingresar al proceso de reciclaje, teniendo en cuenta que los residuos deben pesar más de cero y no superar los 5 kg. Al finalizar, muestra la cantidad de residuos registrados por categoría y cuántos fueron aceptados.
	Definir peso, i, plastico, papel, vidrio, organico, aceptados Como Entero;
	Definir tiporesiduo Como Caracter;
	
	Para i<-1 Hasta 10 Con Paso 1 Hacer
		Escribir " ingresa el tipo de residuo que quieres elegir ( PL= plastico, P= papel, V= vidrio, O= organico)";
		Leer tiporesiduo;
		
		Segun tiporesiduo Hacer
			caso "PL":
				Escribir " plastico, residuo elegido";
				plastico<-plastico + 1;
			Caso "P":
				Escribir " papel, residuo elegido";
				papel<-papel + 1;
			Caso "V":
				Escribir " vidrio, residuo elegido";
				vidrio<- vidrio + 1;
			Caso "O":
				Escribir " organico, residuo elegido";
				organico<-organico + 1;
			De Otro Modo:
				Escribir " tipo de residuo invalido";
		Fin Segun
		
		Escribir " ingresa el peso del residuo";
		Leer peso;
		
		Si peso > 0 y peso <= 5 Entonces
			Escribir " puede ingresar al proceso de reciclaje";
			aceptados<-aceptados + 1;
		SiNo
			Escribir " no puede ingresar al proceso de reciclaje";
		Fin Si
	Fin Para
	
	Escribir " cantidad de residuos de plastico:" + ConvertirATexto(plastico);
	Escribir " cantidad de residuos de papel:" + ConvertirATexto(papel);
	Escribir " cantidad de residuos de vidrio:" + ConvertirATexto(vidrio);
	Escribir " cantidad de residuos organicos:" + ConvertirATexto(organico);
	Escribir " cantidad de residuos aceptados" + ConvertirATexto(aceptados);
FinAlgoritmo
