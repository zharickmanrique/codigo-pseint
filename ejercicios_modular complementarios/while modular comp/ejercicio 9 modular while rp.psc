// Una empresa de servicios públicos necesita registrar el consumo diario de agua de una vivienda durante una semana. El usuario deberá ingresar el consumo de cada día. Mientras no se hayan registrado los siete días, el programa deberá continuar solicitando datos. Al finalizar, deberá mostrar el consumo total y el promedio diario.

Funcion consumodiario <- ingresar_consumodiario
	Definir consumodiario Como Real;
	Escribir " ingrese el consumo de agua del dia";
	Leer consumodiario;
FinFuncion

Funcion consumototal <- calcular_consumototal(consumototal, consumodiario)
	consumototal <- consumototal + consumodiario;
FinFuncion

Funcion promediodiario <- calcular_promediodiario(consumototal)
	Definir promediodiario Como Real;
	promediodiario <- consumototal / 7;
FinFuncion

Funcion mostrar_resultados(consumototal, promediodiario)
	Escribir " el consumo total del agua es: " + ConvertirATexto(consumototal);
	Escribir " el promedio diario es: " + ConvertirATexto(promediodiario);
FinFuncion

Algoritmo consumo_agua
	Mientras dia < 7 Hacer
		consumodiario <- ingresar_consumodiario();
		consumototal <- calcular_consumototal(consumototal, consumodiario);
		dia <- dia + 1;
	FinMientras
	promediodiario <- calcular_promediodiario(consumototal);
	mostrar_resultados(consumototal, promediodiario);
FinAlgoritmo