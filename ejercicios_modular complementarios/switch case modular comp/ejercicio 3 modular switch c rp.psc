//Una institución educativa necesita un programa en el que el usuario ingrese un número del 1 al 7. El sistema deberá mostrar el día de la semana correspondiente, considerando que el número 1 representa el lunes y el número 7 representa el domingo.

Funcion num <- ingresar_numero
	Definir num Como Entero;
	Escribir " ingrese un numero del 1 al 7";
	Leer num;
Fin Funcion

Funcion mostrar_lunes
	Escribir " corresponde al dia lunes";
FinFuncion

Funcion mostrar_martes
	Escribir " corresponde al dia martes";
FinFuncion

Funcion mostrar_miercoles
	Escribir " corresponde al dia miercoles";
FinFuncion

Funcion mostrar_jueves
	Escribir " corresponde al dia jueves";
FinFuncion

Funcion mostrar_viernes
	Escribir " corresponde al dia viernes";
FinFuncion

Funcion mostrar_sabado
	Escribir " corresponde al dia sabado";
FinFuncion

Funcion mostrar_domingo
	Escribir " corresponde al dia domingo";
FinFuncion

Funcion mostrar_error
	Escribir " ERROR, numero invalido";
FinFuncion

Algoritmo institucion_educativa
	num <- ingresar_numero
	Segun num Hacer
		caso 1:
			mostrar_lunes();
		caso 2:
			mostrar_martes();
		caso 3:
			mostrar_miercoles();
		caso 4:
			mostrar_jueves();
		caso 5:
			mostrar_viernes();
		caso 6:
			mostrar_sabado();
	    caso 7:
			mostrar_domingo();
		De Otro Modo:
			mostrar_error();
	Fin Segun
	
	
FinAlgoritmo
