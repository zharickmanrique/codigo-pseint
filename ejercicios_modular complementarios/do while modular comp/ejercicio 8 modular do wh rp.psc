// Desarrolla un programa que permita registrar los préstamos de libros de una biblioteca. El usuario debe ingresar el título del libro y los días de préstamo. El proceso continuará hasta que decida dejar de registrar préstamos. Al finalizar, muestra los libros prestados y el total de días acumulados.

Funcion titulo <- ingresar_titulo
	Definir titulo Como Caracter
	Escribir " ingresa el titulo del libro";
	Leer titulo;
Fin Funcion

Funcion dias <- ingresar_dias
	Definir dias Como Entero;
	Escribir " ingresa los dias de prestamos del libro";
	Leer dias;
FinFuncion

Funcion mensaje <- crear_mensaje(titulo, dias)
	Definir mensaje Como Caracter;
	mensaje= "titulo:" + titulo + " ";
FinFuncion 

Funcion acumulador <- crear_acumulador(acumulador, mensaje)
	acumulador = acumulador + mensaje;
FinFuncion

Funcion totaldias <- calcular_totaldias(totaldias, dias)
	totaldias <- totaldias + dias;
FinFuncion

Funcion mostrar_acumulador(acumulador)
	Escribir "lista de los libros prestados:";
	Escribir acumulador;
FinFuncion 

Funcion mostrar_totaldias(totaldias)
	Escribir " el total de dias acumulados es:" + ConvertirATexto(totaldias);
FinFuncion

Algoritmo prestamos_libros
	Definir respuesta Como Caracter;
	respuesta <- "no";
	mensaje <- " ";
	acumulador <- " ";
	Repetir
		titulo <- ingresar_titulo();
		dias <- ingresar_dias();
		
		mensaje <- crear_mensaje(titulo, dias);
		acumulador <- crear_acumulador(acumulador, mensaje);
		totaldias <- calcular_totaldias(totaldias, dias);
		
		Escribir " quiere seguir registrando prestamos de libros (si/no)";
		Leer respuesta;
	Hasta Que respuesta= "no"
	mostrar_acumulador(acumulador);
	mostrar_totaldias(totaldias);
	
FinAlgoritmo
