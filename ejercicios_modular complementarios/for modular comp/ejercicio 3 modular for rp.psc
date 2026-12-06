// Desarrolla un programa que permita ingresar el precio de 8 prendas de vestir. El sistema deberá calcular y mostrar el total de la compra.

Funcion precio <- ingresar_precio
	Definir precio Como Real;
	Escribir " ingrese el precio de la prenda de vestir";
	Leer precio;
Fin Funcion

Funcion totalcompra <- calcular_totalcompra(totalcompra, precio)
	totalcompra <- totalcompra + precio;
FinFuncion

Funcion mostrar_totalcompra(totalcompra)
	Escribir " el total de la compra es: $" + ConvertirATexto(totalcompra);
FinFuncion

Algoritmo prendas_vestir
	Definir i Como Entero
	Para i<-1 Hasta 8 Con Paso 1 Hacer
		precio <- ingresar_precio();
		
		totalcompra <- calcular_totalcompra(totalcompra, precio);
	Fin Para
	mostrar_totalcompra(totalcompra);
	
FinAlgoritmo
	
	

