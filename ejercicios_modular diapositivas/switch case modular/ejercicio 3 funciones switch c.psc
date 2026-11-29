Funcion edad <- ingresar_edad
	Definir edad Como Entero;
	Escribir "ingresa tu edad";
	Leer edad;
Fin Funcion

Funcion categoria <- elegir_categoria(edad)
	Definir categoria como entero
	Si edad < 7 Entonces
		categoria<-1;
	SiNo
		Si edad >= 7 y edad <= 17 Entonces
			categoria<-2;
		SiNo
			Si edad >= 18 y edad <= 30 Entonces
				categoria<-3;
			SiNo
				Si edad >30 Entonces
					categoria<-4;
				SiNo
					
				Fin Si
				
			Fin Si
			
		Fin Si
		
	Fin Si
FinFuncion

Funcion mostrar_categoria(categoria)
	Segun categoria Hacer
		caso 1:
			Escribir "niños";
			Escribir " se recomienda peliculas animadas y educativas aptas para todas las edades";
		caso 2:
			Escribir "niños y adolescentes";
			Escribir " se recomienda peliculas adecuadas para la familia, como animaciones, aventuras y comedias familiares";
		caso 3:
			Escribir " adultos";
			Escribir " se recomienda peliculas con variedad de generos como accion, drama, comedia y ciencia ficcion";
		caso 4:
			Escribir " mayores";
			Escribir " se recomienda peliculas clasicas y dramas que sean de su interes";
		De Otro Modo:
			Escribir " pelicula no valida";
	Fin Segun
FinFuncion

Algoritmo peliculas
	edad <- ingresar_edad();
	categoria <- elegir_categoria(edad);
	mostrar_categoria(categoria);
	
FinAlgoritmo
