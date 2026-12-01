Funcion producto <- PedirProducto
	Definir producto Como Cadena
	
	Escribir "Ingrese el producto:"
	Leer producto
FinFuncion

Funcion precio <- PedirPrecio
	Definir precio Como Real
	
	Escribir "Ingrese el precio:"
	Leer precio
FinFuncion

Funcion total <- AcumularVenta(total, precio)
	
	total <- total + precio
	
FinFuncion

Algoritmo RegistroVentas
	
	Definir producto, resumen Como Cadena
	Definir precio, totalVentas Como Real
	Definir opcion Como Caracter
	
	totalVentas <- 0
	resumen <- ""
	
	Repetir
		
		producto <- PedirProducto()
		
		precio <- PedirPrecio()
		
		totalVentas <- AcumularVenta(totalVentas, precio)
		
		resumen <- resumen + producto + "; "
		
		Escribir "¿Desea registrar otra venta? (S/N)"
		Leer opcion
		
	Hasta Que opcion = "N" O opcion = "n"
	
	Escribir "PRODUCTOS VENDIDOS:"
	Escribir resumen
	
	Escribir "TOTAL DE VENTAS: "
	Escribir totalVentas
	
FinAlgoritmo