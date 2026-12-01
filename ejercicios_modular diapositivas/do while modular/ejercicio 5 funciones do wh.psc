Funcion tarea <- PedirTarea
	Definir tarea Como Cadena
	
	Escribir "Ingrese la tarea:"
	Leer tarea
FinFuncion

Funcion fecha <- PedirFecha
	Definir fecha Como Cadena
	
	Escribir "Ingrese la fecha de vencimiento:"
	Leer fecha
FinFuncion

Funcion lista <- AgregarTarea(lista, tarea, fecha)
	
	lista <- lista + tarea + " - " + fecha + "; "
	
FinFuncion

Algoritmo GestionTareas
	
	Definir tarea, fecha, lista Como Cadena
	Definir opcion Como Caracter
	
	lista <- ""
	
	Repetir
		
		tarea <- PedirTarea()
		
		fecha <- PedirFecha()
		
		lista <- AgregarTarea(lista, tarea, fecha)
		
		Escribir "¿Desea agregar otra tarea? (S/N)"
		Leer opcion
		
	Hasta Que opcion = "N" O opcion = "n"
	
	Escribir "LISTA DE TAREAS"
	Escribir lista
	
FinAlgoritmo