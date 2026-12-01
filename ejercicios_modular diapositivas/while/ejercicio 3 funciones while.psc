Funcion cantpaginas <- ingresar_cantpaginas
	Definir cantpaginas Como Entero;
	Escribir "ingrese la cantidad de paginas que desea imprimir";
	Leer cantpaginas;
Fin Funcion

Funcion papeldisponible<- actualizar_papel(papeldisponible, cantpaginas)
	papeldisponible <- papeldisponible - cantpaginas;
FinFuncion

Funcion mostrar_papeldisponible(papeldisponible)
	Escribir " papel restante:" + ConvertirATexto(papeldisponible); 
FinFuncion

Funcion mostrar_impresion
	Escribir " impresion realizada correctamente";
FinFuncion

Algoritmo impresora
	Definir papeldisponible Como Entero;
	papeldisponible <- 200;
	cantpaginas <- ingresar_cantpaginas();
	
	Mientras papeldisponible > cantpaginas Hacer
		
		papeldisponible<- actualizar_papel(papeldisponible, cantpaginas);
		mostrar_papeldisponible(papeldisponible);
		mostrar_impresion();
		cantpaginas <- ingresar_cantpaginas();
		
	Fin Mientras
	
	Escribir "proceso impresion finalizado";
    Escribir "papel insuficiente";
FinAlgoritmo
