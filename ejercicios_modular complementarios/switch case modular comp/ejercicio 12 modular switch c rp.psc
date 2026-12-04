// Un parqueadero necesita calcular el cobro según el tipo de vehículo que ingresa. El usuario podrá seleccionar automóvil, motocicleta, camioneta o bicicleta. Según la selección, el programa deberá solicitar el tiempo de permanencia y calcular el valor a pagar utilizando la tarifa correspondiente por hora.

Funcion tipovehiculo <- seleccionar_tipovehiculo
	Definir tipovehiculo Como Caracter;
	Escribir " selecciona el tipo de vehiculo que ingresa (A= automovil, M= motocicleta, C= camioneta, B= bicicleta)";
	Leer tipovehiculo;
Fin Funcion

Funcion horas <- ingresar_horas
	Escribir "ingrese el tiempo de permanencia";
	Leer horas;
FinFuncion

Funcion calcular_cobro(tipovehiculo, horas)
	Segun tipovehiculo Hacer
		caso "A":
			valortotal <- horas * 4000;
			Escribir " el valor total a pagar por el automovil es de:" + ConvertirATexto(valortotal);
		Caso "M":
			valortotal <- horas * 3000;
			Escribir " el valor total a pagar por la motocicleta es de:" + ConvertirATexto(valortotal);
		Caso "C":
			valortotal <- horas * 5000;
			Escribir " el valor total a pagar por la camioneta es de:" + ConvertirATexto(valortotal);
		Caso "B":
			valortotal <- horas * 2000;
			Escribir " el valor total a pagar por la bicicleta es de:" + ConvertirATexto(valortotal);
		De Otro Modo:
			Escribir "opcion no valida";
	Fin Segun
FinFuncion

Algoritmo parqueadero
	tipovehiculo <- seleccionar_tipovehiculo();
	horas <- ingresar_horas();
	calcular_cobro(tipovehiculo, horas);
FinAlgoritmo
