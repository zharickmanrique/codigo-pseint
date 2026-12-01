//Una institución educativa necesita controlar el préstamo de computadores a sus estudiantes. El programa debe solicitar la cantidad de computadores disponibles y comprobar si hay al menos uno. Si hay equipos disponibles, debe verificar si el estudiante presentó su carné institucional para autorizar el préstamo. Si no presenta el carné, no se le entrega el equipo. Si no hay computadores disponibles, el programa debe informar que debe esperar hasta que se devuelva uno.

Funcion cantcomputadores <- ingresar_cantcomputadores
	Definir cantcomputadores Como Entero;
	Escribir " ingresa la cantidad de computadores disponibles";
	Leer cantcomputadores;
Fin Funcion

Funcion carnet <- verificar_carnet
	Definir carnet Como Caracter;
	Escribir "presento su carnet institucional (si/no)";
	Leer carnet;
FinFuncion

Funcion mostrar_prestamoautorizado
	Escribir " prestamo autorizado, puede recibir el computador";
FinFuncion

Funcion mostrar_prestamonoautorizado
	Escribir " no se le entrega el computador porque no presento carnet";
FinFuncion

Funcion mostrar_computadoresnodisponibles
	Escribir " no hay computadoras disponibles, esperar a que devuelvan una";
FinFuncion

Algoritmo prestamo_computadores
	cantcomputadores <- ingresar_cantcomputadores();
	
	Si cantcomputadores >= 1 Entonces
		carnet <- verificar_carnet();
		Si carnet = "si" Entonces
			mostrar_prestamoautorizado();
		SiNo
			mostrar_prestamonoautorizado();
		Fin Si
	SiNo
		mostrar_computadoresnodisponibles();
	Fin Si

FinAlgoritmo
