// Desarrolla un programa que permita ingresar el nombre y precio de 5 productos. Utiliza un ciclo Para para registrar la información y una condición para identificar cuáles productos cuestan más de $50.000 y cuáles cuestan $50.000 o menos. Al finalizar, muestra los resultados de la clasificación.

Funcion nombre <- ingresar_nombre(i)
	Definir nombre Como Caracter;
	Escribir " ingresa el nombre del producto:" + ConvertirATexto(i);
	Leer nombre;
Fin Funcion

Funcion precio <- ingresar_precio
	Definir precio Como Real;
	Escribir " ingresa el precio del producto";
	Leer precio;
FinFuncion

Funcion mensaje <- crear_mensaje(nombre, precio)
    Definir mensaje Como Caracter;
	mensaje= "nombre:" + nombre + " " + "precio:" + ConvertirATexto(precio) + " ";
FinFuncion 

Funcion acumuladorcaros <- crear_acumuladorcaros(acumuladorcaros, mensaje)
    acumuladorcaros <- acumuladorcaros + mensaje;
FinFuncion

Funcion caros <- calcular_caros(caros)
	caros <- caros + 1;
FinFuncion

Funcion acumuladorbaratos <- crear_acumuladorbaratos(acumuladorbaratos, mensaje)
    acumuladorbaratos <- acumuladorbaratos + mensaje;
FinFuncion

Funcion baratos <- calcular_baratos(baratos)
	baratos <- baratos + 1;
FinFuncion

Funcion mostrar_acumuladorbaratos(acumuladorbaratos)
	Escribir "Productos que cuestan $50.000 o menos:";
	Escribir acumuladorbaratos;
FinFuncion

Funcion mostrar_acumuladorcaros(acumuladorcaros)
	Escribir "Productos que cuestan mas de $50.000:";
	Escribir acumuladorcaros
FinFuncion

Funcion mostrar_caros(caros)
	Escribir "cantidad:" + ConvertirATexto(caros);
FinFuncion

Funcion mostrar_baratos(baratos)
	Escribir "cantidad:" + ConvertirATexto(baratos);
FinFuncion

Algoritmo baratos_caros
	Definir i Como Entero
	acumuladorCaros<-" ";
	acumuladorBaratos<-" ";
	Para i<-1 Hasta 5 Con Paso 1 Hacer
		nombre <- ingresar_nombre(i);
		precio <- ingresar_precio;
		Si precio > 50000 Entonces
			mensaje <- crear_mensaje(nombre, precio);
			acumuladorcaros <- crear_acumuladorcaros(acumuladorcaros, mensaje);
			caros <- calcular_caros(caros);
		SiNo
			mensaje <- crear_mensaje(nombre, precio);
			acumuladorbaratos <- crear_acumuladorbaratos(acumuladorbaratos, mensaje);
			baratos <- calcular_baratos(baratos);
		Fin Si
	Fin Para
	mostrar_acumuladorcaros(acumuladorcaros);
	mostrar_caros(caros);
	
	mostrar_acumuladorbaratos(acumuladorbaratos);
	mostrar_baratos(baratos);
FinAlgoritmo
