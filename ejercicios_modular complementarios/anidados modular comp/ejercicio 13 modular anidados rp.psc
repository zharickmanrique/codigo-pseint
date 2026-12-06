// Crea un programa que permita registrar los servicios realizados a 10 vehículos. Para cada vehículo, muestra un menú con las opciones: cambio de aceite, revisión de frenos, alineación y mantenimiento general. Utiliza Segun para identificar el servicio y asignar su precio. Utiliza Si/Sino para aplicar un descuento del 5 % cuando el valor del servicio supere los $150.000. Al finalizar, muestra el total recaudado.

Funcion servicio <- ingresar_servicio
	Definir servicio Como Caracter;
	Escribir "seleccione el servicio (C= cambio de aceite, R= revision de frenos, A= alineacion, M= mantenimiento general)";
	Leer servicio;
FinFuncion

Funcion precio <- calcular_precio(servicio)
	Definir precio Como Real;
	Segun servicio Hacer
		Caso "C":
			Escribir "servicio elegido: cambio de aceite";
			precio <- 70000;
		Caso "R":
			Escribir "servicio elegido: revision de frenos";
			precio <- 100000;
		Caso "A":
			Escribir "servicio elegido: alineacion";
			precio <- 155000;
		Caso "M":
			Escribir "servicio elegido: mantenimiento general";
			precio <- 200000;
		De Otro Modo:
			Escribir "servicio no valido";
	FinSegun
FinFuncion

Funcion precio <- validar_precio(precio)
	Definir descuento Como Real;
	Si precio > 150000 Entonces
		descuento <- precio * 0.05;
		precio <- precio - descuento;
		Escribir "descuento aplicado del 5%";
	SiNo
		Escribir "no se aplica descuento";
	FinSi
FinFuncion

Funcion mostrar_precio(precio)
	Escribir " valor a pagar: $" + ConvertirATexto(precio);
FinFuncion

Funcion total <- calcular_total(total, precio)
	total <- total + precio;
FinFuncion

Funcion mostrar_total(total)
	Escribir "total recaudado: $" + ConvertirATexto(total);
FinFuncion

Algoritmo registro_servicios
	Definir i Como Entero;

	Para i <- 1 Hasta 10 Con Paso 1 Hacer
		servicio <- ingresar_servicio();
		
		precio <- calcular_precio(servicio);
		precio <- validar_precio(precio);
		
		mostrar_precio(precio);
		
		total <- calcular_total(total, precio);
	FinPara
	mostrar_total(total);
	
FinAlgoritmo