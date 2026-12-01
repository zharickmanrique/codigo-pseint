//Desarrolla un programa en PSeInt que permita gestionar la reserva de habitaciones de un hotel. El programa debe solicitar la cantidad de habitaciones disponibles y verificar si existe disponibilidad. Si la cantidad de habitaciones es igual o superior a cero, debe preguntar al cliente si realizó el pago inicial correspondiente al 30 %. Si responde que sí, debe mostrar un mensaje indicando que la reserva fue confirmada; de lo contrario, debe informar que la reserva está pendiente. Si no hay habitaciones disponibles, debe indicar que el cliente debe elegir otra fecha.

Funcion habitaciones <- ingresar_habitaciones
	Definir habitaciones Como Entero;
	Escribir " ingrese la cantidad de habitaciones disponibles";
	Leer habitaciones;
Fin Funcion

Funcion pago <- verificar_pago
	Definir pago Como caracter;
	Escribir " realizo el pago inicial del 30% (si/no)";
	Leer pago;
FinFuncion

Funcion mostrar_reservaconfirmada
	Escribir " reserva confirmada";
FinFuncion

Funcion mostrar_reservanoconfirmada
	Escribir " reserva pendiente";
FinFuncion

Funcion mostrar_habitaciones
	Escribir " no hay habitaciones disponibles, debe elegir otra fecha";
FinFuncion

Algoritmo reservas_hotel
	habitaciones <- ingresar_habitaciones();
	Si habitaciones >= 1 Entonces
		pago <- verificar_pago();
		Si pago = "si" Entonces
			mostrar_reservaconfirmada();
		SiNo
			mostrar_reservanoconfirmada();
		Fin Si
	SiNo
		mostrar_habitaciones();
	FinSi
	
FinAlgoritmo
