// Desarrolla un programa que permita registrar a los asistentes de un evento. El usuario debe ingresar el nombre y la edad de cada participante. El registro continuará hasta que el usuario desee finalizar. Al finalizar, muestra la lista de asistentes y cuántas personas participaron.

Funcion nombre <- ingresar_nombre
	Definir nombre Como Caracter;
	Escribir " ingrese su nombre";
	Leer nombre;
Fin Funcion

Funcion edad <- ingresar_edad
	Definir edad Como Entero;
	Escribir " ingrese su edad";
	Leer edad;
FinFuncion

Funcion mensaje <- crear_mensaje(nombre, especie, edad)
	Definir mensaje Como Caracter;
	mensaje= "nombre:" + nombre + " " + "edad:" + ConvertirATexto(edad) + " ";
FinFuncion

Funcion acumulador <- crear_acumulador(acumulador, mensaje)
	acumulador = acumulador + mensaje;
FinFuncion

Funcion cantidad <- calcular_cantidad(cantidad)
	cantidad <- cantidad + 1;
FinFuncion

Funcion mostrar_acumulador(acumulador)
	Escribir "lista de los asistentes:";
	Escribir acumulador;
FinFuncion

Funcion mostrar_cantidad(cantidad)
	Escribir " la cantidad de personas que participaron es:" + ConvertirATexto(cantidad);
FinFuncion

Algoritmo lista_asistentes
	Definir respuesta Como Caracter;
	respuesta <- "no";
	mensaje <- " ";
	acumulador <- " ";
	Repetir
		nombre <- ingresar_nombre();
		edad <- ingresar_edad();
		mensaje <- crear_mensaje(nombre, especie, edad);
		acumulador <- crear_acumulador(acumulador, mensaje);
		cantidad <- calcular_cantidad(cantidad);
		
		Escribir " desea seguir registrando personas (si/no)";
		Leer respuesta;
		
	Hasta Que respuesta = "no"
	mostrar_acumulador(acumulador);
	mostrar_cantidad(cantidad);
	
	
	
FinAlgoritmo
