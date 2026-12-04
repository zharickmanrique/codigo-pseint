//Un hotel necesita un programa para que sus clientes seleccionen el tipo de habitación que desean reservar. Las opciones son doble, familiar y suite. Según la opción elegida, el programa deberá solicitar el número de noches y calcular el costo total de la reserva según la tarifa por noche.

Funcion tipohab <- elegir_tipohab
	Definir tipohab Como Caracter;
	Escribir " seleccione el tipo de habitacion que desea reservar (D= doble, F= familiar, S= suite)";
	Leer tipohab;
Fin Funcion

Funcion numNoches <- ingresar_numNoches
	Definir numNoches Como Entero;
	Escribir " ingresa el numero de noches que se va a hospedar";
	Leer numNoches;
FinFuncion

Funcion costodoble <- calcular_costodoble(numNoches)
	Definir costodoble Como Real;
	costodoble <- numNoches * 100000;
FinFuncion

Funcion mostrar_costodoble(costodoble)
	Escribir " el costo total de la habitacion doble es:" + ConvertirATexto(costodoble);
FinFuncion

Funcion costofamiliar <- calcular_costofamiliar(numNoches)
	Definir costofamiliar Como Real;
	costofamiliar <- numNoches * 150000;
FinFuncion

Funcion mostrar_costofamiliar(costofamiliar)
	Escribir " el costo total de la habitacion familiar es:" + ConvertirATexto(costofamiliar);
FinFuncion

Funcion costosuite <- calcular_costosuite(numNoches)
	Definir costosuite Como Real;
	costosuite <- numNoches * 200000;
FinFuncion

Funcion mostrar_costosuite(costosuite)
	Escribir " el costo total de la habitacion suite es:" + ConvertirATexto(costosuite);
FinFuncion

Funcion mostrar_error
	Escribir " tipo de habitacion no valida";
FinFuncion

Algoritmo tipos_habitaciones
	tipohab <- elegir_tipohab();
	Segun tipohab Hacer
		caso "D":
			numNoches <- ingresar_numNoches();
			costodoble <- calcular_costodoble(numNoches);
			mostrar_costodoble(costodoble);
		Caso "F":
			numNoches <- ingresar_numNoches();
			costofamiliar <- calcular_costofamiliar(numNoches);
			mostrar_costofamiliar(costofamiliar);
		Caso "S":
			numNoches <- ingresar_numNoches();
			costosuite <- calcular_costosuite(numNoches);
			mostrar_costosuite(costosuite);
		De Otro Modo:
			mostrar_error();
	Fin Segun
	
FinAlgoritmo
