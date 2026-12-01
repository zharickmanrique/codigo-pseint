// una empresa de mensajeria necesita ingresar el peso de un paquete y compararlo con el limite de 50kg, el sistema debe indicar si el paquete cumple con el limite o si lo supera

Funcion peso <- ingresar_peso
	Definir peso Como Real;
	Escribir "ingresa el peso de tu paquete";
	Leer peso;
Fin Funcion

Funcion valido <- validar_peso(peso)
	Si peso <= 50 Entonces
		valido <- Verdadero;
	SiNo
		valido <- Falso;
	Fin Si
FinFuncion

Funcion mostrar_limitenormal
	Escribir " el paquete cumple con el limite";
FinFuncion

Funcion mostrar_limitesuperado
	Escribir " ERROR, el paquete supera el limite";
FinFuncion

Algoritmo empresa_mensajeria
	peso <- ingresar_peso();
	valido <- validar_peso(peso);
	
	Si valido = Verdadero Entonces
		mostrar_limitenormal();
	SiNo
		mostrar_limitesuperado();
	Fin Si
	
FinAlgoritmo
