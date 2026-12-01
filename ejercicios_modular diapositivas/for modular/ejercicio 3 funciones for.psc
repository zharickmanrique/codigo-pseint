Funcion nombre <- PedirNombre
	Definir nombre Como Cadena
	
	Escribir "Ingrese el nombre:"
	Leer nombre
FinFuncion

Funcion telefono <- PedirTelefono
	Definir telefono Como Cadena
	
	Escribir "Ingrese el telefono:"
	Leer telefono
FinFuncion

Funcion lista <- AgregarContacto(lista, nombre, telefono)
	
	lista <- lista + nombre + " - " + telefono + "; "
	
FinFuncion

Algoritmo AgendaContactos
	
	Definir nombre, telefono, lista Como Cadena
	Definir cantidad, i Como Entero
	
	lista <- ""
	
	Escribir "¿Cuantos contactos desea registrar?"
	Leer cantidad
	
	Para i <- 1 Hasta cantidad Con Paso 1 Hacer
		
		nombre <- PedirNombre()
		
		telefono <- PedirTelefono()
		
		lista <- AgregarContacto(lista, nombre, telefono)
		
	FinPara
	
	Escribir "CONTACTOS REGISTRADOS"
	Escribir lista
	
FinAlgoritmo