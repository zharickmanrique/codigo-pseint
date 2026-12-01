Funcion producto <- PedirProducto
	Definir producto Como Cadena
	
	Escribir "Ingrese el nombre del producto:"
	Leer producto
FinFuncion

Funcion precio <- PedirPrecio
	Definir precio Como Real
	
	Escribir "Ingrese el precio del producto:"
	Leer precio
FinFuncion

Funcion total <- AcumularCompra(total, precio)
	
	total <- total + precio
	
FinFuncion

Algoritmo TiendaVirtual
	
	Definir cantidad, i Como Entero
	Definir producto, listaProductos Como Cadena
	Definir precio, totalCompra Como Real
	
	listaProductos <- ""
	totalCompra <- 0
	
	Escribir "¿Cuantos productos desea agregar?"
	Leer cantidad
	
	Para i <- 1 Hasta cantidad Hacer
		
		producto <- PedirProducto()
		
		precio <- PedirPrecio()
		
		totalCompra <- AcumularCompra(totalCompra, precio)
		
		listaProductos <- listaProductos + producto + "; "
		
	FinPara
	
	Escribir "PRODUCTOS AGREGADOS:"
	Escribir listaProductos
	
	Escribir "TOTAL DE LA COMPRA: ", totalCompra
	
FinAlgoritmo