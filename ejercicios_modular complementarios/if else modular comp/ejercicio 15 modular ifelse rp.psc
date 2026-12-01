// Una institución educativa necesita un programa para gestionar la inscripción de aspirantes. El programa debe solicitar la edad de la persona y verificar si cumple con la edad mínima de 16 años para participar en el curso. Si cumple con la edad mínima, debe comprobar si realizó el pago de inscripción de $80.000. Si realizó el pago, se confirma la inscripción; si no lo realizó, se informa que el pago está pendiente. Si no cumple con la edad mínima, debe indicar que no puede inscribirse.

Funcion edad <- ingresar_edad
	Definir edad Como Entero;
	Escribir " ingresa tu edad";
	Leer edad;
Fin Funcion

Funcion pago <- verificar_pago
	Definir pago Como Caracter;
	Escribir " realizo el pago de inscripcion de $80.0000 (si/no) ";
	Leer pago;
FinFuncion

Funcion mostrar_inscripcion
	Escribir " puede participar en el curso";
FinFuncion

Funcion mostrar_inscripcionlista
	Escribir " inscripcion confirmada";
FinFuncion

Funcion mostrar_inscripcionnolista
	Escribir " el pago esta pendiente";
FinFuncion

Funcion mostrar_noinscripcion
	Escribir " no puede inscribirse";
FinFuncion

Algoritmo inscripcion_aspirantes
	edad <- ingresar_edad()
	Si edad >= 16  Entonces
		mostrar_inscripcion();
		pago <- verificar_pago()
		
		Si pago = "si" Entonces
			mostrar_inscripcionlista();
		SiNo
			mostrar_inscripcionnolista();
		Fin Si
	SiNo
		mostrar_noinscripcion();
	Fin Si
	
	
FinAlgoritmo
