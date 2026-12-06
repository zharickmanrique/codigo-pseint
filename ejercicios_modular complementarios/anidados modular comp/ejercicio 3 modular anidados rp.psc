// Crea un programa que permita registrar el consumo eléctrico de 7 viviendas. Para cada vivienda, solicita los kilovatios consumidos durante el mes. Utiliza Si/Sino para identificar si el consumo supera los 150 kWh. Al finalizar, muestra el consumo total y cuántas viviendas superaron el límite.

Funcion consumo <- ingresar_consumo
	Definir consumo Como entero;
	Escribir " ingresa los kilovatios consumidos en el mes";
	Leer consumo;
Fin Funcion

Funcion viviendas <- calcular_viviendas(viviendas)
	viviendas <- viviendas + 1;
FinFuncion

Funcion mostrar_mensaje
	Escribir " no supero el consumo";
FinFuncion

Funcion consumototal <- calcular_consumototal(consumototal, consumo)
	consumototal <- consumototal + consumo;
FinFuncion

Funcion mostrar_resultados(consumototal, viviendas)
	Escribir " consumo total:" + ConvertirATexto(consumototal);
	Escribir " viviendas que superaron el limite:" + ConvertirATexto(viviendas);
FinFuncion

Algoritmo consumo_electrico
	Definir i Como Entero
	Para i<-1 Hasta 7 Con Paso 1 Hacer
		consumo <- ingresar_consumo();
		Si consumo > 150 Entonces
			viviendas <- calcular_viviendas(viviendas);
		SiNo
			mostrar_mensaje();
		Fin Si
		consumototal <- calcular_consumototal(consumototal, consumo);
	Fin Para
	mostrar_resultados(consumototal, viviendas);
FinAlgoritmo
