// Una biblioteca desea crear un programa que permita a sus usuarios seleccionar una acción. Las opciones son consultar libros, prestar un libro, devolver un libro o consultar las normas de la biblioteca. Según la opción elegida, el programa deberá mostrar un mensaje con la acción correspondiente.

Funcion tipoopcion <- seleccionar_tipoopcion
	Definir tipoopcion Como Caracter;
	Escribir " ingrese la opcion que desea realizar en la biblioteca (CL=consultar libros, PL= prestar un libro, DL= devolver un libro, CNB= consultar las normas de la biblioteca ";
	Leer tipoopcion;
Fin Funcion

Funcion mostrar_cl
	Escribir " accion elegida, consultar libros";
FinFuncion

Funcion mostrar_pl
	Escribir " accion elegida, prestar un libro";
FinFuncion

Funcion mostrar_dl
	Escribir " accion elegida, devolver un libro"
FinFuncion

Funcion mostrar_cnb
	Escribir " accion elegida, consultar las normas de la biblioteca";
FinFuncion

Funcion mostrar_error
	Escribir " accion invalida";
FinFuncion

Algoritmo biblioteca
	tipoopcion <- seleccionar_tipoopcion();
	Segun tipoopcion Hacer
		caso "CL":
			mostrar_cl();
		caso "PL":
			mostrar_pl();
		caso "DL":
			mostrar_dl();
		caso "CNB":
			mostrar_cnb();
		De Otro Modo:
			mostrar_error();
	Fin Segun
	

	
FinAlgoritmo
