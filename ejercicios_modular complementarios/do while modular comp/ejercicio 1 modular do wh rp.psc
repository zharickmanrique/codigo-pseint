// Crea un programa que permita registrar películas. El usuario debe ingresar el título, el género y la duración de cada película. Utiliza un bucle para continuar registrando películas hasta que decida detenerse. Al finalizar, muestra la lista de películas registradas mediante un acumulador de texto y la cantidad total de películas.

Funcion titulopeli <- ingresar_titulopeli
	Definir titulopeli Como Caracter;
	Escribir "ingrese el titulo de la pelicula";
	Leer titulopeli;
Fin Funcion

Funcion generopeli <- ingresar_generopeli
	Definir generopeli Como Caracter;
	Escribir "ingrese el genero de la pelicula";
	Leer generopeli;
FinFuncion

Funcion duracionpeli <- ingresar_duracionpeli
	Definir duracionpeli como caracter;
	Escribir "ingrese la duracion de la pelicula";
	Leer duracionpeli;
FinFuncion

Funcion mensaje <- crear_mensaje(titulopeli, generopeli, duracionpeli)
	Definir mensaje Como Caracter;
	mensaje= "titulopeli:" + titulopeli + " " +  "generopeli:" + generopeli + " " + "duracionpeli:" + duracionpeli + " ";
FinFuncion

Funcion acumulador <- crear_acumulador(acumulador, mensaje)
	acumulador = acumulador + mensaje;
FinFuncion

Funcion mostrar_acumulador(acumulador)
	Escribir "lista de peliculas registradas:";
	Escribir acumulador;
FinFuncion

Funcion cantidad <- calcular_cantidad(cantidad)
	cantidad <- cantidad + 1;
FinFuncion

Funcion mostrar_cantidad(cantidad)
	Escribir "la cantidad total de peliculas es:" + ConvertirATexto(cantidad);
FinFuncion

Algoritmo registro_peliculas
	Definir respuesta Como Caracter
	respuesta <- "no"
	acumulador <- " "
	mensaje <- " "
	Repetir
		titulopeli <- ingresar_titulopeli();
        generopeli <- ingresar_generopeli();
		duracionpeli <- ingresar_duracionpeli();
		
		mensaje <- crear_mensaje(titulopeli, generopeli, duracionpeli);
		acumulador <- crear_acumulador(acumulador, mensaje);
		cantidad <- calcular_cantidad(cantidad);
		
		Escribir " desea seguir ingresando mas peliculas(si/no)";
		Leer respuesta;
	Hasta Que respuesta = "no"
	
	mostrar_acumulador(acumulador);
	mostrar_cantidad(cantidad);
FinAlgoritmo
