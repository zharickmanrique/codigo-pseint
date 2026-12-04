// Una tienda virtual necesita un programa para registrar la opinión de sus clientes sobre un producto. El usuario podrá seleccionar una calificación de una a cinco estrellas. Según el número de estrellas, el programa deberá mostrar un mensaje que describa el nivel de satisfacción del cliente.

Funcion calificacion <- ingresar_calificacion
	Definir calificacion Como Entero;
	Escribir " ingresa tu calificacion del producto de 1 a 5 estrellas";
	leer calificacion;
Fin Funcion

Funcion mostrar_horrible
	Escribir " calificacion: horrible";
FinFuncion

Funcion mostrar_malo
	Escribir " calificacion: malo";
FinFuncion

Funcion mostrar_aceptable
	Escribir " calificacion: aceptable";
FinFuncion

Funcion mostrar_bueno
	Escribir " calificacion: bueno";
FinFuncion

Funcion mostrar_excelente
	Escribir " calificacion: increible";
FinFuncion

Funcion mostrar_error
	Escribir " calificacion invalida";
FinFuncion

Algoritmo tienda_opinion
	calificacion <- ingresar_calificacion();
	Segun calificacion Hacer
		caso 1:
			mostrar_horrible();
		caso 2:
			mostrar_malo();
		caso 3:
			mostrar_aceptable();
		caso 4:
			mostrar_bueno();
		caso 5:
			mostrar_excelente();
		De Otro Modo:
			mostrar_error();
	Fin Segun
FinAlgoritmo
