// Una cafetería necesita un programa para registrar los pedidos de sus clientes. El usuario deberá seleccionar entre café, jugo natural, sándwich o empanada. Luego, deberá ingresar la cantidad que desea comprar. Según el producto seleccionado, el programa deberá calcular el subtotal, aplicar un descuento del 10 % cuando la compra supere los $50.000 y mostrar el valor final que debe pagar el cliente.

Funcion producto <- seleccionar_producto
	Definir producto Como Caracter
	Escribir " seleccione el producto que desee (C= cafe, J= jugo natural, S= sandwich, E= empanada):";
	Leer producto;
Fin Funcion

Funcion cant <- ingresar_cant
	Definir cant Como Entero;
	Escribir " ingrese la cantidad que desea comprar";
	Leer cant;
FinFuncion

Funcion calcular_pedidos(producto, precio, subtotal, cant, valorfinal)
	Segun producto Hacer
		caso "C":
			precio <- 3000;
			subtotal <- cant * precio;
			Escribir "el subtotal del producto es: $" + ConvertirATexto(subtotal);
			Si subtotal > 50000 Entonces
				descuento <- subtotal * 0.10;
			SiNo
				descuento <- 0;
			Fin Si
			valorfinal <- subtotal - descuento;
			Escribir " el descuento es:" + ConvertirATexto(descuento);
			Escribir " el valor final que debe pagar el cliente es:" + ConvertirATexto(valorfinal);
			
		Caso "J":
			precio <- 5000;
			subtotal <- cant * precio;
			Escribir "el subtotal del producto es: $" + ConvertirATexto(subtotal);
			Si subtotal > 50000 Entonces
				descuento <- subtotal * 0.10;
			SiNo
				descuento <- 0;
			Fin Si
			valorfinal <- subtotal - descuento;
			Escribir " el descuento es:" + ConvertirATexto(descuento);
			Escribir " el valor final que debe pagar el cliente es:" + ConvertirATexto(valorfinal);
			
		Caso "S":
			precio <- 10000;
			subtotal <- cant * precio;
			Escribir "el subtotal del producto es: $" + ConvertirATexto(subtotal);
			Si subtotal > 50000 Entonces
				descuento <- subtotal * 0.10;
			SiNo
				descuento <- 0;
			Fin Si
			valorfinal <- subtotal - descuento;
			Escribir " el descuento es:" + ConvertirATexto(descuento);
			Escribir " el valor final que debe pagar el cliente es:" + ConvertirATexto(valorfinal);
		Caso "E":
			precio <- 2000;
			subtotal <- cant * precio
			Escribir "el subtotal del producto es: $" + ConvertirATexto(subtotal);
			Si subtotal > 50000 Entonces
				descuento <- subtotal * 0.10;
			SiNo
				descuento <- 0;
			Fin Si
			valorfinal <- subtotal - descuento;
			Escribir " el descuento es:" + ConvertirATexto(descuento);
			Escribir " el valor final que debe pagar el cliente es:" + ConvertirATexto(valorfinal);
		De Otro Modo:
			Escribir "producto no valido";
	Fin Segun
FinFuncion

Algoritmo pedidos
	producto <- seleccionar_producto();
	cant <- ingresar_cant();
	calcular_pedidos(producto, precio, subtotal, cant, valorfinal);
FinAlgoritmo
