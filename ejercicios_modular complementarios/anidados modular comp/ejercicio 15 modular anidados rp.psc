// Crea un programa que permita registrar 7 reservas de espacios deportivos. Para cada reserva, muestra un menú con las opciones: cancha de fútbol, cancha de baloncesto, cancha de tenis y piscina. Utiliza Segun para asignar el costo correspondiente y solicita la cantidad de horas reservadas. Utiliza Si/Sino para aplicar un descuento del 10 % cuando la reserva sea de 3 horas o más. Al finalizar, muestra el dinero recaudado y la cantidad de reservas por espacio.

Funcion espacio <- ingresar_espacio
	Definir espacio Como Caracter;
	Escribir "ingrese el espacio deportivo (F=futbol, B=baloncesto, T=tenis, P=piscina)";
	Leer espacio;
FinFuncion

Funcion costo <- calcular_costo(espacio)
	Definir costo Como Real;
	Segun espacio Hacer
		Caso "F":
			costo <- 35000;
		Caso "B":
			costo <- 30000;
		Caso "T":
			costo <- 25000;
		Caso "P":
			costo <- 20000;
		De Otro Modo:
			Escribir "servicio invalido";
	FinSegun
FinFuncion

Funcion horas <- ingresar_horas
	Definir horas Como Real;
	Escribir "ingrese la cantidad de horas reservadas";
	Leer horas;
FinFuncion

Funcion futbol <- calcular_futbol(futbol)
	futbol <- futbol + 1;
FinFuncion

Funcion baloncesto <- calcular_baloncesto(baloncesto)
	baloncesto <- baloncesto + 1;
FinFuncion

Funcion tenis <- calcular_tenis(tenis)
	tenis <- tenis + 1;
FinFuncion

Funcion piscina <- calcular_piscina(piscina)
	piscina <- piscina + 1;
FinFuncion

Funcion total <- calcular_total(costo, horas)
	total <- costo * horas;
FinFuncion

Funcion mostrar_total(total)
	Escribir " valor total a pagar:" + ConvertirATexto(total);
FinFuncion

Funcion total <- aplicar_descuento(total, horas)
	Si horas >= 3 Entonces
		total <- total - (total * 0.10);
		Escribir "se aplico un descuento del 10%";
	SiNo
		Escribir "no se aplica descuento";
	FinSi
FinFuncion

Funcion totalrecaudado <- calcular_totalrecaudado(totalrecaudado, total)
	totalrecaudado <- totalrecaudado + total;
FinFuncion

Funcion mostrar_resultados(totalrecaudado, futbol, baloncesto, tenis, piscina)
	Escribir "total de dinero recaudado: $" + ConvertirATexto(totalrecaudado);
	Escribir "cantidad de reservas de futbol: " + ConvertirATexto(futbol);
	Escribir "cantidad de reservas de baloncesto: " + ConvertirATexto(baloncesto);
	Escribir "cantidad de reservas de tenis: " + ConvertirATexto(tenis);
	Escribir "cantidad de reservas de piscina: " + ConvertirATexto(piscina);
FinFuncion

Algoritmo registro_reservas
	Definir futbol, baloncesto, tenis, piscina, i Como Entero;
	
	Para i <- 1 Hasta 7 Con Paso 1 Hacer
		espacio <- ingresar_espacio();
		
		Segun espacio Hacer
			Caso "F":
				futbol <- calcular_futbol(futbol);
			Caso "B":
				baloncesto <- calcular_baloncesto(baloncesto);
			Caso "T":
				tenis <- calcular_tenis(tenis);
			Caso "P":
				piscina <- calcular_piscina(piscina);
		FinSegun
		
		costo <- calcular_costo(espacio);
		horas <- ingresar_horas();
		
		total <- calcular_total(costo, horas);
		total <- aplicar_descuento(total, horas);
		
		mostrar_total(total);
		totalrecaudado <- calcular_totalrecaudado(totalrecaudado, total);
	FinPara
	
	mostrar_resultados(totalrecaudado, futbol, baloncesto, tenis, piscina);
FinAlgoritmo
