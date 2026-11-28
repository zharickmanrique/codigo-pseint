Algoritmo ejercicio_6
	// Desarrolla un programa que simule un sistema de gestión documental. Muestra un menú con las opciones: crear documento, consultar documento, modificar documento y eliminar documento. Utiliza Segun para ejecutar las operaciones y Mientras para mantener activo el sistema hasta seleccionar salir. Lleva un contador de documentos creados y eliminados. No permitirá eliminar documentos cuando no existan registros disponibles.
	Definir respuesta, opcion_tipo Como Caracter;
	Definir creados, eliminados, disponibles Como Entero;
	
	respuesta<-"si";
	
	Mientras respuesta = "si" Hacer
		Escribir "Ingrese la opcion que deseas elegir (C= crear documento, S= consultar documento, M= modificar documento, E= eliminar documento)";
		Leer opcion_tipo;
		
		Segun opcion_tipo Hacer
			Caso "C":
				Escribir "documento creado correctamente";
				creados<-creados + 1;
				disponibles<-disponibles + 1;
				
			Caso "S":
				Si disponibles > 0 Entonces
					Escribir "documento consultado correctamente";
				Sino
					Escribir "no existen documentos disponibles";
				FinSi
				
			Caso "M":
				Si disponibles > 0 Entonces
					Escribir "documento modificado correctamente";
				Sino
					Escribir "no existen documentos para modificar";
				FinSi
				
			Caso "E":
				Si disponibles > 0 Entonces
					Escribir "documento eliminado correctamente";
					eliminados<-eliminados + 1;
					disponibles<-disponibles - 1;
				Sino
					Escribir "no existen documentos para eliminar";
				FinSi
				
			De Otro Modo:
				Escribir "opcion no valida";
		FinSegun
		
		Escribir "desea seguir utilizando el sistema (si/no)";
		Leer respuesta;
	FinMientras
	
	Escribir "cantidad de documentos creados:" + ConvertirATexto(creados);
	Escribir "cantidad de documentos eliminados:" + ConvertirATexto(eliminados);
	Escribir "cantidad de documentos disponibles:" + ConvertirATexto(disponibles);
FinAlgoritmo
