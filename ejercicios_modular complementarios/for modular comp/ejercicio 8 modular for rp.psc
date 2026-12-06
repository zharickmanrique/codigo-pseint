// Desarrolla un programa que permita ingresar el nombre y la cantidad disponible de 10 productos. Al finalizar, deberá mostrar cuáles productos tienen menos de 5 unidades.

Funcion nombre <- ingresar_nombre(i)
	Definir nombre Como Caracter;
	Escribir " ingrese el nombre del producto:" + ConvertirATexto(i);
	Leer nombre;
Fin Funcion

Funcion cant <- ingresar_cant
    Definir cant Como Entero;
	Escribir " ingrese la cantidad disponible";
	Leer cant;
FinFuncion

Funcion productos <- crear_productos(nombre, cant)
	productos= productos +  "nombre:" + nombre + " " + "cant:" + ConvertirATexto(cant) + "unidades" + " ";
FinFuncion

Funcion mostrar_productos(productos)
	Escribir " productos con menos de 5 unidades";
	Escribir productos;
FinFuncion

Algoritmo info_productos
	Definir i Como Entero
	Para i<-1 Hasta 10 Con Paso 1 Hacer
		nombre <- ingresar_nombre(i);
		cant <- ingresar_cant();
		
		Si cant < 5  Entonces
			productos <- crear_productos(nombre, cant);
		FinSi
		
	Fin Para
	mostrar_productos(productos);
	
FinAlgoritmo
