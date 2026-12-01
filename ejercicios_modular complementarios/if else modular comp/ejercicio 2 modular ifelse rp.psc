//una empresa de servicios necesita consultar el monto pagado por un cliente y determinar si la factura esta completamente cancelada o si todavia tiene un saldo pendiente

Funcion monto <- ingresar_monto
	Definir monto Como Real;
	Escribir " ingresa el monto pagado del servicio";
	Leer monto;
Fin Funcion

Funcion valido <- validar_monto(monto)
	Si monto >= 50000 Entonces
		valido <- Verdadero;
	SiNo
		valido <- Falso;
	Fin Si
FinFuncion

Funcion mostrar_facturapagada
	Escribir " la factura esta completamente cancelada";
FinFuncion

Funcion mostrar_facturapendiente
	Escribir " tiene un saldo pendiente";
FinFuncion

Algoritmo factura
	
	monto <- ingresar_monto();
	valido <- validar_monto(monto);
	Si valido = Verdadero Entonces
		mostrar_facturapagada();
	SiNo
		mostrar_facturapendiente();
	Fin Si
FinAlgoritmo
