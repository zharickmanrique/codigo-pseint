// Una persona necesita conocer si el dinero que tiene disponible es suficiente para organizar una fiesta. El programa debe solicitar el presupuesto disponible y el costo del alquiler del lugar. Si el presupuesto alcanza para pagar el alquiler, debe calcular cuánto dinero sobra y comprobar si ese saldo es suficiente para contratar un servicio de sonido que cuesta $300.000. Si no alcanza para pagar el alquiler, debe informar que el presupuesto inicial es insuficiente.

Funcion presupuesto <- ingresar_presupuesto
	Definir presupuesto Como Real;
	Escribir " ingrese su presupuesto disponible";
	Leer presupuesto;
Fin Funcion

Funcion preciolugar <- ingrese_preciolugar
	Definir preciolugar Como Real;
	Escribir " ingrese el precio del lugar";
	Leer preciolugar;
FinFuncion

Funcion saldo <- calcular_saldo(presupuesto, preciolugar)
	Definir saldo Como Real;
	saldo <- presupuesto - preciolugar;
FinFuncion

Funcion mostrar_saldo(saldo)
	Escribir " el dinero sobrante es: " + ConvertirATexto(saldo);
FinFuncion

Funcion mostrar_dinerosuficiente
	Escribir " el dinero sobrante es suficiente para contratar el servicio de sonido";
FinFuncion

Funcion mostrar_dineronosuficiente
	Escribir " el dinero sobrante no es suficiente para contratar el servicio de sonido";
FinFuncion

Funcion mostrar_presupuestoinsuficiente
	Escribir " el presupuesto es insuficiente";
FinFuncion

Algoritmo presupuesto_fiesta
	presupuesto <- ingresar_presupuesto();
	preciolugar <- ingrese_preciolugar();
	
	Si presupuesto >= preciolugar Entonces
		saldo <- calcular_saldo(presupuesto, preciolugar);
		mostrar_saldo(saldo);
		Si saldo >= 300000 Entonces
			mostrar_dinerosuficiente();
		SiNo
			mostrar_dineronosuficiente();
		Fin Si
	SiNo
		mostrar_presupuestoinsuficiente();
	Fin Si

FinAlgoritmo
