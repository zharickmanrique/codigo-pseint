// Desarrolla un programa que permita registrar mascotas en una veterinaria. El usuario debe ingresar el nombre, la especie y la edad de cada mascota. El proceso continuará hasta que decida no registrar más animales. Al finalizar, muestra todos los registros utilizando un acumulador de texto.

Funcion nombre <- ingresar_nombre
	Definir nombre Como Caracter;
	Escribir " ingresa el nombre de tu mascota";
	Leer nombre;
Fin Funcion

Funcion especie <- ingresar_especie
	Definir especie Como Caracter;
	Escribir " ingresa la especie de tu mascota";
	Leer especie;
FinFuncion

Funcion edad <- ingresar_edad
	Definir edad Como Entero;
	Escribir " ingresa la edad de tu mascota";
	Leer edad;
FinFuncion

Funcion mensaje <- crear_mensaje(nombre, especie, edad)
	Definir mensaje Como Caracter;
	mensaje= "nombre:" + nombre + " " + "especie:" + especie + " " + "edad:" + ConvertirATexto(edad)+ " ";
FinFuncion

Funcion acumulador <- crear_acumulador(acumulador, mensaje)
	acumulador = acumulador + mensaje;
FinFuncion

Funcion mostrar_acumulador(acumulador)
	Escribir "lista de registros de mascotas:";
	Escribir acumulador;
FinFuncion


Algoritmo registro_mascotas
	Definir respuesta Como Caracter
	respuesta <- "no"
	acumulador <- " "
	mensaje <- " "
	Repetir
		nombre <- ingresar_nombre();
		especie <- ingresar_especie();
		edad <- ingresar_edad();
		
		mensaje <- crear_mensaje(nombre, especie, edad);
		acumulador <- crear_acumulador(acumulador, mensaje);
		
		Escribir " deseas ingresar mas mascotas";
		Leer respuesta;
	Hasta Que respuesta = "no"
	mostrar_acumulador(acumulador);
FinAlgoritmo
