Funcion plato <- ingresar_plato
	Definir plato Como Caracter;
	Escribir " ingrese el plato que desea adquirir: (hamburguesa y gaseosa = H+G, hotdog y frappe= H+F, pizza y jugo = P+J)";
	Leer plato;
Fin Funcion

Funcion precio <- mostrar_precio(plato)
	Segun plato Hacer
		caso "H+G":
			precio <- 20000;
		caso "H+F":
			precio <- 15000;
		caso "P+J":
			precio <- 10000;
		De Otro Modo:
			Escribir "error"
	Fin Segun
FinFuncion

Funcion total <- calcular_total(total, precio)
	total <- total + precio;
FinFuncion

Funcion mostrar_total(total)
	Escribir " el costo del menu es:" + ConvertirATexto(total);
	Escribir "gracias por visitarnos";
FinFuncion

Algoritmo menu
	Definir respuesta Como Caracter;
	respuesta ="no";
	Repetir
		plato <- ingresar_plato();
		precio <- mostrar_precio(plato);
		total <- calcular_total(total, precio);
		mensaje <- crear_mensaje;
		
		Escribir "desea seguir ingresando mas platos";
		Leer respuesta;
	Hasta Que respuesta= "no"
	mostrar_total(total);
FinAlgoritmo
