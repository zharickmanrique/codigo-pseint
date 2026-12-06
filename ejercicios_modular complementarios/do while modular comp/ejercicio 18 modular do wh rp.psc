// Crea un programa que simule la reproducción de videos en una plataforma. El usuario debe ingresar la duración de cada video que desea reproducir. El programa debe acumular los minutos reproducidos y permitir agregar nuevos videos hasta que el usuario decida detener la reproducción. Al finalizar, muestra el tiempo total reproducido.

Funcion duracion <- ingresar_duracion
	Definir duracion Como real;
	Escribir "ingrese la duracion del video que desea reproducir en minutos";
	Leer duracion;
Fin Funcion

Funcion totalreproducido <- calcular_totalreproducido(totalreproducido, duracion)
	totalreproducido  <- totalreproducido + duracion;
FinFuncion

Funcion mostrar_totalreproducido(totalreproducido)
	Escribir " el tiempo total reproducido es:" + ConvertirATexto(totalreproducido) + "min";
FinFuncion

Algoritmo reproduccion_videos
	Definir totalreproducido Como Real
	Definir respuesta Como Caracter
	respuesta <- "no"
	Repetir
		duracion <- ingresar_duracion();
		totalreproducido <- calcular_totalreproducido(totalreproducido, duracion);
		
		Escribir " desea seguir reproduciendo la duracion del video (si/no)";
		Leer respuesta;
	Hasta Que respuesta= "no"
	mostrar_totalreproducido(totalreproducido);
	
FinAlgoritmo
