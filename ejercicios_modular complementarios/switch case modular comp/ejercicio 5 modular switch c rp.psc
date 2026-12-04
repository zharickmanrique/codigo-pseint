// 	// Un cine necesita un programa para que los clientes seleccionen el tipo de entrada que desean comprar. Las opciones son entrada para niño, adulto o adulto mayor. Según la opción seleccionada, el programa deberá mostrar el precio de la entrada.

Funcion tipo <- seleccionar_tipo
	Definir tipo Como Caracter;
	Escribir "seleccione el tipo de entrada que desea comprar (N= niño, A= adulto, AM= adulto mayor)";
	Leer tipo;
Fin Funcion

Funcion mostrar_precio1
	Escribir " el precio de la entrada es $10000";
FinFuncion

Funcion mostrar_precio2
	Escribir " el precio de la entrada es $15000";
FinFuncion

Funcion mostrar_precio3
	Escribir " el precio de la entrada es $20000";
FinFuncion

Funcion mostrar_error
	Escribir " entrada invalida";
FinFuncion

Algoritmo cine
	tipo <- seleccionar_tipo
	Segun tipo Hacer
		caso "N":
			mostrar_precio1();
		caso "A":
			mostrar_precio2();
		caso "AM":
			mostrar_precio3();
		De Otro Modo:
			mostrar_error();
	FinSegun
	
FinAlgoritmo
