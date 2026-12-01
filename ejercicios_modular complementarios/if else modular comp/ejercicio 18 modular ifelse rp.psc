// Una aerolínea necesita revisar el equipaje de sus pasajeros. Si la maleta pesa más de 20 kilogramos, debe comprobar si supera los 25 kilogramos. Si supera ese límite, el pasajero debe retirar algunos objetos o pagar el procedimiento correspondiente. Si pesa más de 20, pero no supera los 25 kilogramos, debe pasar por el control de equipaje adicional.

Funcion peso <- ingresar_peso
	Definir peso Como Real;
	Escribir " ingresa el peso de tu equipaje";
	Leer peso;
Fin Funcion

Funcion retirar_objetos
	Escribir " debe retirar algunos objetos o pagar el procedimiento correspondiente";
FinFuncion

Funcion controlar_equipaje
	Escribir " debe pasar por el control de equipaje adicional";
FinFuncion

Funcion verificar_equipaje
	Escribir " el equipaje no supera los 20 kilogramos";
FinFuncion

Algoritmo equipaje_pasajeros
	peso <- ingresar_peso();
	
	Si peso > 20 Entonces
		Si peso > 25  Entonces
			retirar_objetos();
		SiNo
			controlar_equipaje();
		Fin Si
	SiNo
		verificar_equipaje();
	Fin Si

FinAlgoritmo
