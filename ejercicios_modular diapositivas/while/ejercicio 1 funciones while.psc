Funcion saldo <- mostrar_saldo
	Definir saldo Como Real;
	saldo <- 1000000;
FinFuncion

Funcion monto <- ingresar_monto(saldo)
	Definir monto Como Real;
	Escribir "ingresa el monto que desea retirar";
	Leer monto;
	
	Mientras monto > saldo Hacer
		Escribir " saldo insuficiente";
		Escribir " ingresa otro monto";
		Leer monto;
	Fin Mientras
Fin Funcion

Funcion saldorestante <- calcular_saldorestante(saldo, monto)
	Definir saldorestante Como Real;
	saldorestante <- saldo - monto;
FinFuncion

Funcion mostrar_saldorestante(saldorestante)
	Escribir "retiro con exito";
	Escribir "el saldo restante es de:" + ConvertirATexto(saldorestante);
FinFuncion

Algoritmo cajero_automatico
	saldo <- 1000000;
	monto <- ingresar_monto(saldo);
	saldorestante <- calcular_saldorestante(saldo, monto);
	mostrar_saldorestante(saldorestante);
FinAlgoritmo
