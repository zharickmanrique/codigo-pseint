Algoritmo ejercicio_15
	// Crea un programa que permita registrar 7 reservas de espacios deportivos. Para cada reserva, muestra un menú con las opciones: cancha de fútbol, cancha de baloncesto, cancha de tenis y piscina. Utiliza Segun para asignar el costo correspondiente y solicita la cantidad de horas reservadas. Utiliza Si/Sino para aplicar un descuento del 10 % cuando la reserva sea de 3 horas o más. Al finalizar, muestra el dinero recaudado y la cantidad de reservas por espacio.
	Definir espacio Como Caracter;
	Definir horas, costo, total, totalrecaudado Como Real;
	Definir futbol, baloncesto, tenis, piscina, i Como Entero;
	
	Para i<-1 Hasta 7 Con Paso 1 Hacer
		Escribir "ingrese el espacio deportivo que deseas elegir(F=futbol, B=baloncesto, T=tenis, P=piscina)";
		Leer espacio;
		Segun espacio Hacer
			caso "F":
				costo<-35000;
				futbol<-futbol + 1;
			caso "B":
				costo<-30000;
				baloncesto<-baloncesto + 1;
			caso "T":
				costo<-25000;
				tenis<-tenis+ 1;
			caso "P":
				costo<-20000;
				piscina<-piscina + 1;
			De Otro Modo:
				Escribir " servicio invalido";
		FinSegun
		Escribir " ingresa la cantidad de horas reservadas";
		Leer horas;
		
		total<-costo * horas;
		
		Si horas >= 3 Entonces
			total<-total - ( total * 0.10);
			Escribir "se aplico un descuento del 10%";
		SiNo
			Escribir " no se aplica descuento";
		Fin Si
		
		Escribir " valor total a pagar:" + ConvertirATexto(total);
		totalrecaudado<-totalrecaudado + total;
	Fin Para
	
	Escribir "total de dinero recaudado:$" + ConvertirATexto(totalrecaudado);
	Escribir "cantidad de reservas de futbol:" + ConvertirATexto(futbol);
	Escribir "cantidad de reservas de baloncesto:" + ConvertirATexto(baloncesto);
	Escribir "cantidad de reservasde tenis:" + ConvertirATexto(tenis);
	Escribir "cantidad de reservas de piscina:" + ConvertirATexto(piscina);
FinAlgoritmo
