// Una tienda necesita un programa para registrar las ventas realizadas durante el día. El usuario deberá ingresar el valor de cada venta y el programa deberá acumular el dinero vendido. El registro continuará mientras el usuario desee seguir ingresando ventas. Al finalizar, se deberá mostrar la cantidad de ventas realizadas y el valor total recaudado.

Funcion venta <- ingresar_venta
	Definir venta Como Real;
	Escribir " ingrese el valor de venta";
	Leer venta;
FinFuncion

Funcion total <- acumular_total(total, venta)
	total <- total + venta;
FinFuncion

Funcion cant <- contar_ventas(cant)
	cant <- cant + 1;
FinFuncion

Funcion mostrar_resultados(cant, total)
	Escribir " la cantidad de ventas realizadas es: " + ConvertirATexto(cant)
	Escribir " el valor total recaudado es: " + ConvertirATexto(total)
FinFuncion

Algoritmo registro_ventas
	
	Definir respuesta Como Caracter;
	respuesta <- "si";
	
	Mientras respuesta = "si" Hacer
		venta <- ingresar_venta();
		total <- acumular_total(total, venta);
		cant <- contar_ventas(cant);
		
		Escribir " desea ingresar otra venta (si/no)"
		Leer respuesta;
	FinMientras
	
	mostrar_resultados(cant, total);
FinAlgoritmo