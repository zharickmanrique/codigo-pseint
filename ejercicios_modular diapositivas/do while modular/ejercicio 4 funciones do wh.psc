Funcion nota <- PedirNota
	Definir nota Como Real
	
	Escribir "Ingrese una nota:"
	Leer nota
FinFuncion

Funcion total <- AcumularNotas(total, nota)
	total <- total + nota
FinFuncion

Funcion MostrarResultado(promedio)
	Escribir "Promedio: ", promedio
	
	Si promedio >= 3 Entonces
		Escribir "APROBADO"
	Sino
		Escribir "REPROBADO"
	FinSi
FinFuncion

Algoritmo PromedioExamenes
	
	Definir nota, suma, promedio Como Real
	Definir cantidad Como Entero
	Definir opcion Como Caracter
	
	suma <- 0
	cantidad <- 0
	
	Repetir
		
		nota <- PedirNota()
		
		suma <- AcumularNotas(suma, nota)
		
		cantidad <- cantidad + 1
		
		Escribir "¿Desea ingresar otra nota? (S/N)"
		Leer opcion
		
	Hasta Que opcion = "N" O opcion = "n"
	
	promedio <- suma / cantidad
	
	MostrarResultado(promedio)
	
FinAlgoritmo
