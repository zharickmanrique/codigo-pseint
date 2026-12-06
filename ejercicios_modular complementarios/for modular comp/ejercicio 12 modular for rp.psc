// Desarrolla un programa que permita registrar los pedidos de un restaurante. Primero solicita la cantidad de pedidos que se van a realizar. Para cada pedido, solicita el nombre del cliente, el plato solicitado y su precio. Al finalizar, muestra todos los pedidos registrados y el total de dinero que debe recibir el restaurante.

Funcion cant <- ingresar_cant
	Definir cant Como Entero
	Escribir " ingresa la cantidad de pedidos que vas a registrar";
	Leer cant;
Fin Funcion

Funcion cliente <- ingresar_cliente
	Definir cliente Como Caracter
	Escribir " ingresa el nombre del cliente";
	Leer cliente;
FinFuncion

Funcion plato <- ingresar_plato
	Definir plato Como Caracter
	Escribir " ingresa el plato solicitado" ;
	Leer plato;
FinFuncion

Funcion precio <- ingresar_precio
	Definir precio Como Real;
	Escribir " ingresa el precio del plato";
	Leer precio;
FinFuncion

Funcion total <- calcular_total(total, precio)
	total <- total + precio;
FinFuncion

Funcion mensaje <- crear_mensaje(i, cant, cliente, plato, precio)
	Definir mensaje Como Caracter;
	mensaje= "cant" + ConvertirATexto(i) +" cliente:" + cliente + " " + " plato:" + plato + " " + "precio:" + ConvertirATexto(precio) + " ";
FinFuncion  

Funcion acumulador <- crear_acumulador(acumulador, mensaje)
	acumulador = acumulador + mensaje;
FinFuncion

Funcion mostrar_acumulador(acumulador)
	Escribir "pedidos registrados" ;
	Escribir acumulador;
FinFuncion

Funcion mostrar_total(total)
	Escribir " total dinero que debe recibir el restaurante:" + ConvertirATexto(total);
FinFuncion

Algoritmo pedidos_restaurante
	Definir i Como Entero
	mensaje<-" ";
	acumulador<-" ";
	cant <- ingresar_cant
	Para i<-1 Hasta cant Con Paso 1 Hacer
		cliente <- ingresar_cliente();
		plato <- ingresar_plato();
		precio <- ingresar_precio();
		
		total <- calcular_total(total, precio);
		mensaje <- crear_mensaje(i, cant, cliente, plato, precio);
		acumulador <- crear_acumulador(acumulador, mensaje);
	Fin Para
	
	mostrar_acumulador(acumulador);
	mostrar_total(total);
FinAlgoritmo
