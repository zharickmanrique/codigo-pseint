// Una ferretería necesita un programa que permita registrar la compra de un producto. El usuario deberá seleccionar el tipo de producto entre cemento, pintura, herramientas o materiales eléctricos. Después, deberá ingresar la cantidad de unidades que desea comprar y el precio por unidad. Según el producto seleccionado, el programa deberá calcular el subtotal, aplicar el descuento correspondiente a cada categoría y mostrar el total que debe pagar el  cliente.

Funcion tipoproducto <- elegir_tipoproducto
	Definir tipoproducto Como Caracter;
	Escribir "seleccione el tipo de producto que desea comprar( C=cemento, P= pintura, H= herramientas, ME= materiales electricos)";
	Leer tipoproducto;
Fin Funcion

Funcion cant <- ingresar_cant
	Definir cant Como Entero;
	Escribir " ingrese la cantidad de productos";
	Leer cant;
FinFuncion

Funcion calcular_productos(tipoproducto, precio, subtotal, cant, precio, descuento, total)
Segun tipoproducto Hacer
	caso "C":
		Escribir " ingrese el precio por unidad";
		Leer precio;
		subtotal <- cant * precio;
		descuento<- subtotal * 0.15;
		Escribir " el descuento del producto es: " + ConvertirATexto(descuento);
		total<- subtotal - descuento;
		Escribir " el total a pagar por el producto es:" + ConvertirATexto(total);
	Caso "P":
		Escribir " ingrese el precio por unidad";
		Leer precio;
		subtotal <- cant * precio;
		descuento <- subtotal * 0.20;
		Escribir " el descuento del producto es: " + ConvertirATexto(descuento);
		total <- subtotal - descuento;
		Escribir " el total a pagar por el producto es:" + ConvertirATexto(total);
	Caso "H":
		Escribir " ingrese el precio por unidad";
		Leer precio;
		subtotal <- cant * precio;
		descuento <- subtotal * 0.10;
		Escribir " el descuento del producto es: " + ConvertirATexto(descuento);
		total <- subtotal - descuento;
		Escribir " el total a pagar por el producto es:" + ConvertirATexto(total);
	Caso "ME":
		Escribir " ingrese el precio por unidad";
		Leer precio;
		subtotal <- cant * precio;
		descuento <- subtotal * 0.25;
		Escribir " el descuento del producto es: " + ConvertirATexto(descuento);
		total <- subtotal - descuento;
		Escribir " el total a pagar por el producto es:" + ConvertirATexto(total);
	De Otro Modo:
		Escribir " tipo de producto invalido";
Fin Segun
FinFuncion

Algoritmo ferreteria
	tipoproducto <- elegir_tipoproducto();
	cant <- ingresar_cant();
	calcular_productos(tipoproducto, precio, subtotal, cant, precio, descuento, total);
FinAlgoritmo
