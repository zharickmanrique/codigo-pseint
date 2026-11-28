Algoritmo ejercicio_1
	// Crea un programa que permita registrar el peso de 10 paquetes. Utiliza un ciclo Para para solicitar el peso de cada paquete y una condición Si/Sino para determinar si puede ser enviado. Los paquetes con un peso de hasta 20 kg serán aceptados y los que superen ese peso serán rechazados. Al finalizar, muestra la cantidad de paquetes aceptados y rechazados.
	Definir peso, i, aceptados, rechazados Como Entero;
	
	aceptados<-0
	rechazados<-0
	
	Para i<-1 Hasta 10 Con Paso 1 Hacer
		Escribir "ingresa el peso del paquete:" + ConvertirATexto(i);
		Leer peso;
		
		Si peso <= 20 Entonces
			Escribir " paquete aceptado, puede ser enviado";
			aceptados<-aceptados + 1;
		SiNo
			Escribir " paquete rechazado, no puede ser enviado";
			rechazados<-rechazados + 1;
		Fin Si
	Fin Para
	Escribir " cantidad de paquetes aceptados:" + ConvertirATexto(aceptados);
	Escribir " cantidad de paquetes rechazados:" + ConvertirATexto(rechazados);
FinAlgoritmo
