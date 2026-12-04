//Una tienda necesita un programa que permita a sus clientes consultar los precios de diferentes prendas. Las opciones son camiseta, pantalón, vestido y chaqueta. Según la prenda seleccionada, el sistema deberá mostrar su precio.	

Funcion opcionprendas <- elegir_opcionprendas
	Definir opcionprendas Como Caracter;
	Escribir " ingrese el tipo de prenda que desea consultar el precio (C= camiseta, P= pantalon, V= vestido, CH= chaqueta)";
	Leer opcionprendas; 
Fin Funcion

Funcion mostrar_prendac
	Escribir " el precio de la prenda es de: $40000";
FinFuncion

Funcion mostrar_prendap
	Escribir" el precio de la prenda es de: $70000";
FinFuncion

Funcion mostrar_prendav
	Escribir " el precio de la prenda es de: $60000";
FinFuncion

Funcion mostrar_prendach
	Escribir " el precio de la prenda es de: $90000";
FinFuncion

Funcion mostrar_error
	Escribir " opcion incorrecta";
FinFuncion

Algoritmo tienda_ropa
	opcionprendas <- elegir_opcionprendas();
	Segun opcionprendas Hacer
		caso "C":
			mostrar_prendac();
		caso "P":
			mostrar_prendap();
		caso "V":
			mostrar_prendav();
		caso "CH":
			mostrar_prendach();
		De Otro Modo:
			mostrar_error();
	Fin Segun
	
	
FinAlgoritmo
