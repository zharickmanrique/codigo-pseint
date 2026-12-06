// Crea un programa que permita construir una lista de reproducción. El usuario debe ingresar el nombre del artista y el título de cada canción. Utiliza un bucle para agregar canciones hasta que decida finalizar. Al terminar, muestra la lista completa utilizando un acumulador de texto y la cantidad de canciones.

Funcion nombreartista <- ingresar_nombreartista
	Definir nombreartista Como Caracter;
	Escribir " ingresa el nombre del artista";
	Leer nombreartista;
Fin Funcion

Funcion titulo <- ingresar_titulo
	Definir titulo Como Caracter;
	Escribir " ingresa el titulo de la cancion";
	Leer titulo;
FinFuncion

Funcion mensaje <- crear_mensaje(nombreartista, titulo)
	Definir mensaje Como Caracter;
	mensaje= "nombreartista:" + nombreartista + " " + "titulo:" + titulo + " ";
FinFuncion  

Funcion acumulador <- crear_acumulador(acumulador, mensaje)
	acumulador = acumulador + mensaje;
FinFuncion

Funcion cantidad <- calcular_cantidad(cantidad)
	cantidad <- cantidad + 1;
FinFuncion

Funcion mostrar_acumulador(acumulador)
	Escribir "lista de canciones:";
	Escribir acumulador;
FinFuncion

Funcion mostrar_cantidad(cantidad)
	Escribir "cantidad de canciones:" + ConvertirATexto(cantidad);
FinFuncion

Algoritmo lista_reproduccion
	Definir respuesta Como Caracter;
	respuesta<-"no";
	acumulador<-" ";
	mensaje<-" ";
	Repetir
		nombreartista <- ingresar_nombreartista();
		titulo <- ingresar_titulo();
		
		mensaje <- crear_mensaje(nombreartista, titulo);
		acumulador <- crear_acumulador(acumulador, mensaje);
		cantidad <- calcular_cantidad(cantidad);
		
		Escribir " desea agregar mas canciones (si/no)";
		Leer respuesta;
	Hasta Que respuesta = "no"
	mostrar_acumulador(acumulador);
	mostrar_cantidad(cantidad);
FinAlgoritmo
