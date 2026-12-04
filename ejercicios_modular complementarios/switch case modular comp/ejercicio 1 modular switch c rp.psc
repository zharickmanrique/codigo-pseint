//Un banco necesita un programa que permita a sus clientes elegir una operación en un cajero automático. El usuario podrá seleccionar entre consultar saldo, retirar dinero, consignar dinero o salir del sistema. Según la opción elegida, el programa deberá mostrar un mensaje indicando la operación seleccionada.

Funcion operacion <- elegir_operacion
	Definir operacion Como Caracter;
	Escribir " elige una operacion en el cajero automatico ( CS= consultar saldo, RD =retirar dinero, CD = consignar dinero, SS = salir del sistema) ";
	Leer operacion;
Fin Funcion

Funcion consultar_saldo
	Escribir " ha seleccionado consultar saldo";
FinFuncion

Funcion retirar_dinero
	Escribir " ha seleccionado retirar dinero";
FinFuncion

Funcion consignar_dinero
	Escribir " ha seleccionado consignar dinero";
FinFuncion

Funcion salir_sistema
	Escribir " ha seleccionado salir del sistema";
FinFuncion

Funcion operar_invalida
	Escribir " ERROR, operacion invalida";
FinFuncion

Algoritmo banco
	operacion <- elegir_operacion();
	Segun operacion Hacer
		caso "CS":
			consultar_saldo();
		caso "RD":
			retirar_dinero();
		caso "CD":
			consignar_dinero();
		caso "SS":
			salir_sistema();
		De Otro Modo:
			operar_invalida();
	FinSegun
FinAlgoritmo
