Funcion titulo <- ingresar_titulo
	Definir titulo Como Caracter;
	Escribir "ingresa el titulo del libro";
	Leer titulo;
Fin Funcion

Funcion autor <- ingresar_autor
	Definir autor Como Caracter;
	Escribir "ingresa el autor del libro";
	Leer autor;
FinFuncion

Funcion cantidad <- ingresar_cantidad
	Definir cantidad Como Entero;
	Escribir "ingresa la cantidad de paginas del libro";
	Leer cantidad;
FinFuncion

Funcion mensaje <- crear_mensaje(titulo, autor, cantidad)
	Definir mensaje Como Caracter;
	mensaje = "titulo:" + titulo + " " + "autor:" + autor + " " + "cantidad:" + ConvertirATexto(cantidad) + " ";
FinFuncion

Funcion acumulador<- crear_acumulador(acumulador, mensaje)
	acumulador = acumulador + mensaje;
FinFuncion

Funcion mostrar_acumulador(acumulador)
	Escribir "lista de libros:" ;
	Escribir acumulador;
FinFuncion

Algoritmo biblioteca
	Definir respuesta Como Caracter;
	respuesta <- "no";
	mensaje <- " ";
	acumulador <- " ";
	Repetir
		
		titulo <- ingresar_titulo();
		autor <- ingresar_autor();
		cantidad <- ingresar_cantidad();
		mensaje <- crear_mensaje(titulo, autor, cantidad);
		acumulador<- crear_acumulador(acumulador, mensaje);
		
		Escribir "desea seguir ingresando mas libros";
		Leer respuesta;
	Hasta Que respuesta = "no"
	
	mostrar_acumulador(acumulador);
FinAlgoritmo
