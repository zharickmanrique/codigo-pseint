Funcion cantproductos <- ingresar_cantproductos
	Definir cantproductos Como Entero;
	Escribir " ingresa la cantidad de productos vendidos";
	Leer cantproductos;
Fin Funcion

Funcion nombre <- ingresar_nombre
	Definir nombre Como Caracter;
	Escribir "ingresa el nombre del producto";
	Leer nombre;
FinFuncion

Funcion precio <- ingresar_precio
	Definir precio Como Real;
	Escribir "ingresa el precio del producto";
	Leer precio;
FinFuncion

Funcion cantvendida <- ingresar_cantvendida
	Definir cantvendida Como Entero;
	Escribir "ingresa la cantidad vendida del producto";
	Leer cantvendida;
FinFuncion

Funcion totalproducto <- calcular_totalproducto(precio, cantvendida)
	Definir totalproducto Como Real;
	totalproducto <- precio * cantvendida;
FinFuncion

Funcion totalventas <- calcular_totalventas(totalventas, totalproducto)
	totalventas <- totalventas + totalproducto;
FinFuncion

Funcion mostrar_totalproducto(totalproducto)
	Escribir " el total del producto es:" + ConvertirATexto(totalproducto);
FinFuncion

Funcion mostrar_totalventas(totalventas)
	Escribir " el total de los productos vendidos es:" + ConvertirATexto(totalventas);
FinFuncion

Funcion mensaje <- crear_mensaje(nombre, precio, cantvendida)
	Definir mensaje Como Caracter;
	mensaje = "nombre:" + nombre + " " + "precio:" + ConvertirATexto(precio) + " " + "cantvendida:" +  ConvertirATexto(cantvendida) + " "
FinFuncion

Funcion acumulador <- calcular_acumulador(acumulador, mensaje)
	acumulador = acumulador + mensaje;
FinFuncion

Funcion mostrar_acumulador(acumulador)
	Escribir acumulador;
FinFuncion

Algoritmo tienda
	Definir i Como Entero
	cantproductos <- ingresar_cantproductos();
	Para i<-1 Hasta cantproductos Con Paso 1 Hacer
		nombre <- ingresar_nombre();
		precio <- ingresar_precio();
		cantvendida <- ingresar_cantvendida();
		totalproducto <- calcular_totalproducto(precio, cantvendida);
		totalventas <- calcular_totalventas(totalventas, totalproducto);
		mensaje <- crear_mensaje(nombre, precio, cantvendida);
		acumulador <- calcular_acumulador(acumulador, mensaje);
		mostrar_totalproducto(totalproducto);
	Fin Para
	mostrar_totalventas(totalventas);
	mostrar_acumulador(acumulador);
	
FinAlgoritmo
