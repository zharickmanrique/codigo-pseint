// Crea un programa que permita registrar la cantidad de noches reservadas por 10 clientes en un hotel. Para cada cliente, solicita su nombre y la cantidad de noches. Cada noche tiene un costo de $120.000. Al finalizar, muestra el valor que debe pagar cada cliente y el total recaudado.

Funcion cliente <- ingresar_cliente
	Definir cliente Como Caracter;
	Escribir " ingresa el nombre del cliente";
	Leer cliente;
Fin Funcion

Funcion cantnoches <- ingresar_cantnoches
	Definir cantnoches Como Entero;
	Escribir " ingresa la cantidad de noches reservadas";
	Leer cantnoches;
FinFuncion

Funcion pagar <- calcular_pago(cantnoches)
	Definir pagar Como Real;
	pagar <- cantnoches * 120000;
FinFuncion

Funcion totalrecaudado <- calcular_totalrecaudado(totalrecaudado, pagar)
	totalrecaudado <- totalrecaudado + pagar;
FinFuncion

Funcion mostrar_cliente(cliente)
	Escribir "cliente:" + cliente ;
FinFuncion

Funcion mostrar_pago(pagar)
	Escribir "valor que debe pagar " + ConvertirATexto(pagar);
FinFuncion

Funcion mostrar_totalrecaudado(totalrecaudado)
	Escribir " total recaudado:" + ConvertirATexto(totalrecaudado);
FinFuncion

Algoritmo reservas_hotel
	Para i<-1 Hasta 10 Con Paso 1 Hacer
		cliente <- ingresar_cliente();
		cantnoches <- ingresar_cantnoches();
		
		pagar <- calcular_pago(cantnoches);
		totalrecaudado <- calcular_totalrecaudado(totalrecaudado, pagar);
		
		mostrar_cliente(cliente);
		mostrar_pago(pagar);
	Fin Para
	mostrar_totalrecaudado(totalrecaudado);
FinAlgoritmo	
	
