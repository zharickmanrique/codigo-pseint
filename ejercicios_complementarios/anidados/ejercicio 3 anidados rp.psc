Algoritmo ejercicio_3
	// Crea un programa que permita registrar el consumo eléctrico de 7 viviendas. Para cada vivienda, solicita los kilovatios consumidos durante el mes. Utiliza Si/Sino para identificar si el consumo supera los 150 kWh. Al finalizar, muestra el consumo total y cuántas viviendas superaron el límite.
	Definir i, consumo, consumototal, viviendas Como Entero;
	
	Para i<-1 Hasta 7 Con Paso 1 Hacer
		Escribir " ingresa los kilovatios consumidos en el mes";
		Leer consumo;
		
		Si consumo > 150 Entonces
			viviendas<-viviendas + 1;
		SiNo
			Escribir " no supero el consumo";
		Fin Si
		
		consumototal<-consumototal + consumo;
	Fin Para
	Escribir " consumo total:" + ConvertirATexto(consumototal);
	Escribir " viviendas que superaron el limite:" + ConvertirATexto(viviendas);
FinAlgoritmo
