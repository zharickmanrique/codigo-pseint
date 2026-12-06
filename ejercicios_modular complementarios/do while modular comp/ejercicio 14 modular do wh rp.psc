// Desarrolla un programa que permita registrar las reservas de habitaciones de un hotel. El usuario debe ingresar el nombre del huésped, el número de habitación y la cantidad de noches reservadas. El registro continuará hasta que el usuario decida no agregar más reservas. Al finalizar, muestra todas las reservas mediante un acumulador de texto y el total de noches reservadas.

Funcion huesped <- ingresar_nombrehuesped
	Definir huesped Como Caracter
	Escribir " ingresa el nombre del huesped";
	Leer huesped;
Fin Funcion

Funcion numerhab <- ingresar_numerhab
	Definir numerhab Como Entero;
	Escribir " ingresa el numero de la habitacion";
	Leer numerhab;
FinFuncion

Funcion cantnoches <- ingresar_cantnoches
	Definir cantnoches Como Entero;
	Escribir " ingresa el numero de noches reservadas";
	Leer cantnoches;
FinFuncion

Funcion mensaje <- crear_mensaje(huesped, numerhab, cantnoches)
	Definir mensaje Como Caracter;
	mensaje= "huesped:" + huesped + " " + "numerhab:" + ConvertirATexto(numerhab) + " " + "cantnoches:" + ConvertirATexto(cantnoches) + " ";
FinFuncion 

Funcion acumulador <- crear_acumulador(acumulador, mensaje)
	acumulador = acumulador + mensaje;
FinFuncion

Funcion totalnoches <- calcular_totalnoches(totalnoches, cantnoches)
	totalnoches <- totalnoches + cantnoches;
FinFuncion

Funcion mostrar_acumulador(acumulador)
	Escribir "lista de reservas:";
	Escribir acumulador;
FinFuncion

Funcion mostrar_noches(totalnoches)
	Escribir " total de noches reservadas:" + ConvertirATexto(totalnoches);
FinFuncion

Algoritmo sin_titulo
	Definir respuesta Como Caracter;
	respuesta<-"no";
	mensaje<-" ";
	acumulador<-" ";
	Escribir "BIENVENIDO";
	Repetir
		huesped <- ingresar_nombrehuesped();
		numerhab <- ingresar_numerhab();
		cantnoches <- ingresar_cantnoches();
		mensaje <- crear_mensaje(huesped, numerhab, cantnoches);
		acumulador <- crear_acumulador(acumulador, mensaje);
		totalnoches <- calcular_totalnoches(totalnoches, cantnoches);
		
		Escribir " desea seguir ingresando reservas";
		Leer respuesta;
	Hasta Que respuesta = "no"
	
	mostrar_acumulador(acumulador);
	mostrar_noches(totalnoches);
FinAlgoritmo
