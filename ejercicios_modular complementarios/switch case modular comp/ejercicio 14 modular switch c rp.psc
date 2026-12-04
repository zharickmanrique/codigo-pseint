// Un negocio de comidas rápidas necesita un programa que permita seleccionar el estado de un pedido. Las opciones son recibido, en preparación, listo para entregar y entregado. El usuario ingresará el número correspondiente y el programa mostrará el estado del pedido.

Funcion opcionNum <- elegir_opcionNum
	Definir opcionnum Como entero;
	Escribir " ingrese un numero de 1 a 4 para seleccionar el estado de su pedido";
	Leer opcionNum;
Fin Funcion

Funcion mostrar_estado1
	Escribir " estado del pedido: recibido";
FinFuncion

Funcion mostrar_estado2
	Escribir " estado del pedido: en preparacion";
FinFuncion

Funcion mostrar_estado3
	Escribir " estado del pedido: listo para entregar";
FinFuncion

Funcion mostrar_estado4
	Escribir " estado del pedido: entregado";
FinFuncion

Funcion mostrar_error
	Escribir " opcion no valida";
FinFuncion

Algoritmo comidas_rapidas
	opcionNum <- elegir_opcionNum
	Segun opcionNum Hacer
		caso 1:
			mostrar_estado1();
		caso 2:
			mostrar_estado2();
		caso 3:
			mostrar_estado3();
		caso 4:
			mostrar_estado4();
		De Otro Modo:
			mostrar_error();
	Fin Segun
	
	
FinAlgoritmo
