Funcion precio <- ingresar_precio
	Definir precio Como Real;
	Escribir "ingresa el precio del producto";
	Leer precio;
Fin Funcion

Funcion cantidad <- ingresar_cantidad
	Definir cantidad Como Entero;
	Escribir "ingresa la cantidad del producto";
	Leer cantidad;
FinFuncion

Funcion subtotal <- calcular_subtotal(precio, cantidad)
	Definir subtotal Como Real;
	subtotal <- precio * cantidad;
FinFuncion

Funcion mostrar_subtotal(subtotal)
	Escribir " el subtotal del producto es:" + ConvertirATexto(subtotal);
FinFuncion

Funcion costototal <- calcular_costototal(costototal, subtotal)
	costototal <- costototal + subtotal;
FinFuncion

Funcion mostrar_costototal(costototal)
	Escribir " el costo total de la compra es:" + ConvertirATexto( costototal);
FinFuncion

Algoritmo tienda_online
	Definir respuesta Como Caracter;
	respuesta <- "si";
	costototal <- 0;
	
	Mientras respuesta = "si" Hacer
		precio <- ingresar_precio();
		cantidad <- ingresar_cantidad();
		subtotal <- calcular_subtotal(precio, cantidad);
		mostrar_subtotal(subtotal);
		costototal <- calcular_costototal(costototal, subtotal);
		
		Escribir "desea seguir ingresando mas productos (si/no)";
		Leer respuesta;
	Fin Mientras

	mostrar_costototal(costototal);
FinAlgoritmo
