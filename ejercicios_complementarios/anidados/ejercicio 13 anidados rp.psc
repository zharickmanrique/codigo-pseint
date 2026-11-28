Algoritmo ejercicio_13
	// Crea un programa que permita registrar los servicios realizados a 10 vehículos. Para cada vehículo, muestra un menú con las opciones: cambio de aceite, revisión de frenos, alineación y mantenimiento general. Utiliza Segun para identificar el servicio y asignar su precio. Utiliza Si/Sino para aplicar un descuento del 5 % cuando el valor del servicio supere los $150.000. Al finalizar, muestra el total recaudado.
	Definir servicio Como Caracter;
	Definir precio, descuento, total Como Real;
	Definir i Como Entero;
	
	Para i<-1 Hasta 10 Con Paso 1 Hacer
		Escribir " selecciona que servicio deseas elegir para tu vehiculo (C= cambio de aceite, R= revision de frenos, A= alineacion, M= mantenimiento general)";
		Leer servicio;
		Segun servicio Hacer
			caso "C":
				Escribir "servicio elegido: cambio de aceite";
				precio<-70000;
			Caso "R":
				Escribir "servicio elegido: revision de frenos";
				precio<-100000;
			Caso "A":
				Escribir "servicio elegido: alineacion";
				precio<-155000;
			Caso "M":
				Escribir "servicio elegido: mantenimiento general";
				precio<-200000;
			De Otro Modo:
				Escribir "servicio no valido";
		Fin Segun
		
		Si precio > 150000 Entonces
			descuento<-precio * 0.05;
			precio<-precio - descuento;
			Escribir " descuento aplicado del 5%";
		SiNo
			Escribir " no se aplica descuento";
		Fin Si
		
		Escribir " valor a pagar:" + ConvertirATexto(precio);
		total<-total + precio;
	Fin Para
	Escribir " total recaudado:" + ConvertirATexto(total);
FinAlgoritmo
