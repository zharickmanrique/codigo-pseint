Funcion placa <- PedirPlaca
	Definir placa Como Cadena
	
	Escribir "Ingrese la placa del vehiculo:"
	Leer placa
FinFuncion

Funcion hora <- PedirHora
	Definir hora Como Cadena
	
	Escribir "Ingrese la hora de ingreso:"
	Leer hora
FinFuncion

Funcion registro <- AcumularRegistro(registro, placa, hora)
	
	registro <- registro + placa + " - " + hora + "; "
	
FinFuncion

Algoritmo RegistroParqueadero
	
	Definir cantidad, i Como Entero
	Definir placa, hora, registro Como Cadena
	
	registro <- ""
	
	Escribir "Ingrese la cantidad de vehiculos:"
	Leer cantidad
	
	Para i <- 1 Hasta cantidad Hacer
		
		placa <- PedirPlaca()
		
		hora <- PedirHora()
		
		registro <- AcumularRegistro(registro, placa, hora)
		
	FinPara
	
	Escribir "RESUMEN DE VEHICULOS REGISTRADOS"
	Escribir registro
	
FinAlgoritmo