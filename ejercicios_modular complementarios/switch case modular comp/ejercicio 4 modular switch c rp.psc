//Un docente necesita un programa que permita ingresar una calificación entera de 1 a 5. Según la nota ingresada, el sistema deberá mostrar una descripción: 1, deficiente; 2, insuficiente; 3, aceptable; 4, sobresaliente; 5, excelente. Si se ingresa otro número, deberá informar que la calificación no es válida.

Funcion calificacion <- ingresar_calificacion
	Definir calificacion Como Entero;
	Escribir " ingresa tu calificacion de 1 a 5";
	Leer calificacion;
Fin Funcion

Funcion mostrar_deficiente
	Escribir " calificacion: deficiente";
FinFuncion

Funcion mostrar_insuficiente
	Escribir " calificacion: insuficiente";
FinFuncion

Funcion mostrar_aceptable
	Escribir " calificacion: aceptable";
FinFuncion

Funcion mostrar_sobresaliente
	Escribir " calificacion: sobresaliente";
FinFuncion

Funcion mostrar_excelente
	Escribir " calificacion: excelente";
FinFuncion

Funcion mostrar_invalido
	Escribir " calificacion: invalida";
FinFuncion

Algoritmo calificaciones
	calificacion <- ingresar_calificacion();
	Segun calificacion Hacer
		caso 1:
			mostrar_deficiente();
		caso 2:
			mostrar_insuficiente();
		caso 3:
			mostrar_aceptable();
		caso 4:
			mostrar_sobresaliente();
		caso 5:
			mostrar_excelente();
		De Otro Modo:
			mostrar_invalido();
	FinSegun
	
FinAlgoritmo
