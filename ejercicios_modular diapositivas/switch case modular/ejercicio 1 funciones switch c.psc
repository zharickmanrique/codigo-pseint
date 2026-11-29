Funcion producto <- ingresar_producto
	Definir producto Como Caracter
	Escribir "ingresa el tipo de producto que desea comprar: (A=alimentos, V=vestimenta, E=electronicos)"; 
	Leer producto;
Fin Funcion

Funcion cantidad <- ingresar_cantidad
	Definir cantidad Como Entero;
	Escribir "ingresa la cantidad del producto";
	Leer cantidad;
FinFuncion

Funcion precio <- ingresar_precio
	Definir precio Como Real;
	Escribir " ingresa el precio del producto seleccionado";
	Leer precio;
FinFuncion

Funcion subtotal <- calcular_subtotal(precio, cantidad)
	Definir subtotal Como Real;
	subtotal <- precio * cantidad;
FinFuncion

Funcion descuento <- calcular_descuento(producto, subtotal)
	Definir descuento Como Real;
	Segun producto Hacer
		caso "A":
			descuento<-subtotal*0.10;
		caso "V":
			descuento<-subtotal*0.05;
		Caso "E":		
			descuento<-subtotal*0;
		De Otro Modo:
			Escribir "error no es valido";
	Fin Segun
FinFuncion

Funcion total <- calcular_total(subtotal,descuento)
	Definir total Como Real;
	total <- subtotal - descuento;
FinFuncion
	
Funcion mostrar_resultados(subtotal, descuento, total)
	Escribir "el costo del producto sin descuento es:" + ConvertirATexto(subtotal);
	Escribir "el costo del producto con descuento es:" + ConvertirATexto(descuento);
	Escribir "el costo total del producto es:" + ConvertirATexto(total);
FinFuncion

Algoritmo venta
	producto <- ingresar_producto();
	cantidad <- ingresar_cantidad();
	precio <- ingresar_precio();
	subtotal <- calcular_subtotal(precio, cantidad);
	descuento <- calcular_descuento(producto, subtotal);
	total <- calcular_total(subtotal, descuento);
	mostrar_resultados(subtotal, descuento, total);
FinAlgoritmo
