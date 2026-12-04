//Una institución desea desarrollar un programa educativo para enseñar a clasificar residuos. El usuario deberá seleccionar el tipo de residuo que desea clasificar: plástico, papel, vidrio, orgánico . El programa deberá mostrar el contenedor correspondiente a cada selección. La actividad continuará mientras el usuario no elija la opción de salir.	

Funcion tiporesiduo <- seleccionar_tiporesiduo
	Definir tiporesiduo Como Caracter;
	Escribir " seleccione el tipo de residuo que desea clasificar: ( PL= plastico, P= papel, V= vidrio, O= organico)";
	Leer tiporesiduo;
Fin Funcion

Funcion mostrar_pl
	Escribir " agregar al contenedor blanco";
FinFuncion

Funcion mostrar_p
	Escribir " agregar al contenedor blanco";
FinFuncion

Funcion mostrar_v
	Escribir " agregar al contenedor blanco";
FinFuncion

Funcion mostrar_o
	Escribir " agregar al contenedor verde";
FinFuncion

Algoritmo clasificacion_residuos
	Definir respuesta Como Caracter
	respuesta <- "si"
	Mientras respuesta = "si" Hacer
		tiporesiduo <- seleccionar_tiporesiduo
		Segun tiporesiduo Hacer
			caso "PL":
				mostrar_pl();
			Caso "P":
				mostrar_p();
			Caso "V":
				mostrar_v();
			Caso "O":
				mostrar_o();
			De Otro Modo:
				Escribir " tipo de residuo invalido";
		Fin Segun
		
		Escribir " desea salir del programa (si/no)";
		Leer respuesta;
	Fin Mientras
	
FinAlgoritmo
