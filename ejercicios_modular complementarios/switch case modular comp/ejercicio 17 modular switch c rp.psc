// Una empresa necesita calcular el pago semanal de sus empleados según el cargo que desempeñan. El usuario podrá seleccionar entre auxiliar administrativo, vendedor, supervisor o gerente. Después, deberá ingresar las horas trabajadas. Según el cargo seleccionado, el programa deberá establecer el valor de la hora, calcular el salario correspondiente 

Funcion cargo <- elegir_cargo
	Definir cargo Como Caracter;
	Escribir " ingresa el cargo que desempeñas ( AA= auxiliar administrativo, V= vendedor, S= supervisor, G= gerente)";
	Leer cargo;
Fin Funcion

Funcion horas <- ingresar_horas
	Definir horas Como Real;
	Escribir " ingrese las horas trabajadas al mes";
	Leer Horas;
FinFuncion

Funcion calcular_pagosemanal(cargo, valorhora, salario, horas)
	Segun cargo Hacer
		caso "AA":
			valorhora <- 10000;
			Escribir " el valor de la hora es:" + ConvertirATexto(valorhora);
			salario <- horas * valorhora;
			Escribir " el salario correspondiente es:" + ConvertirATexto(salario);
		Caso "V":
			valorhora <- 8000;
			Escribir " el valor de la hora es:" + ConvertirATexto(valorhora);
			salario<- horas * valorhora;
			Escribir " el salario correspondiente es:" + ConvertirATexto(salario);
		Caso "S":
			valorhora <- 15000;
			Escribir " el valor de la hora es:" + ConvertirATexto(valorhora);
			salario <- horas * valorhora;
			Escribir " el salario correspondiente es:" + ConvertirATexto(salario);
		Caso "G":
			valorhora <- 20000;
			Escribir " el valor de la hora es:" + ConvertirATexto(valorhora);
			salario <- horas * valorhora;
			Escribir " el salario correspondiente es:" + ConvertirATexto(salario);
		De Otro Modo:
			Escribir " cargo no valido";
	Fin Segun
	
FinFuncion

Algoritmo pagos_semanales
	cargo <- elegir_cargo();
	horas <- ingresar_horas();
	calcular_pagosemanal(cargo, valorhora, salario, horas);
FinAlgoritmo
