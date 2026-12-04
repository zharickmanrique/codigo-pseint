// Una empresa de transporte necesita monitorear la velocidad de un vehículo durante un recorrido. El usuario deberá ingresar las velocidades registradas. Mientras la velocidad sea inferior a 80 km/h, el programa deberá continuar solicitando mediciones. Si se registra una velocidad igual o superior a 80 km/h, deberá mostrar una advertencia e informar la velocidad que generó la alerta.

Funcion velocidad <- ingresar_velocidad
	Definir velocidad Como Real;
	Escribir " ingrese la velocidad del vehiculo";
	Leer velocidad;
Fin Funcion

Funcion mostrar_mensajevelocidad
	Escribir " velocidad permitida";
FinFuncion

Funcion mostrar_advertencia
	Escribir "ADVERTENCIA, supero el limite de velocidad";
FinFuncion

Funcion mostrar_velocidad(velocidad)
	Escribir " la velocidad que genero la alerta fue:" + ConvertirATexto(velocidad) + "km/h"	
FinFuncion

Algoritmo empresa_transporte
	
	Mientras velocidad < 80 Hacer
		velocidad <- ingresar_velocidad();
		Si velocidad <= 80 Entonces
			mostrar_mensajevelocidad();
		Fin Si
	Fin Mientras
	
	mostrar_advertencia();
	mostrar_velocidad(velocidad);
	
FinAlgoritmo
