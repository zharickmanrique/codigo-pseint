Algoritmo ejercicio_19
//	Desarrolla un programa en PSeInt que permita gestionar la reserva de habitaciones de un hotel. El programa debe solicitar la cantidad de habitaciones disponibles y verificar si existe disponibilidad. Si la cantidad de habitaciones es igual o superior a cero, debe preguntar al cliente si realizó el pago inicial correspondiente al 30 %. Si responde que sí, debe mostrar un mensaje indicando que la reserva fue confirmada; de lo contrario, debe informar que la reserva está pendiente. Si no hay habitaciones disponibles, debe indicar que el cliente debe elegir otra fecha.
	
	Definir habitaciones Como entero
	Definir pago Como Caracter
	
	Escribir " ingrese la cantidad de habitaciones disponibles"
	Leer habitaciones
	
	Si habitaciones >= 0 Entonces
		Escribir " realizo el pago inicial del 30% (si/no)"
		Leer pago
		Si pago = "si" Entonces
			Escribir " reserva confirmada"
		SiNo
			Escribir " reserva pendiente"
		Fin Si
	SiNo
		Escribir " no hay habitaciones disponibles, debe elegir otra fecha"
	Fin Si
	
	
	FinAlgoritmo
