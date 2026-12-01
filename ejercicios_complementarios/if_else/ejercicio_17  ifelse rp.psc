Algoritmo ejercicio_17
	// Desarrolla un programa en PSeInt que solicite la cantidad de productos fabricados por un trabajador durante la semana y evalúe su rendimiento. Si fabrica menos de 1000 productos, debe informar que no alcanzó la meta semanal. Si fabrica entre 1000 y 1199 productos, debe indicar que su rendimiento es satisfactorio. Finalmente, si fabrica 1200 productos o más, debe informar que su rendimiento es destacado.
	
	Definir cantproductos Como Entero;
	
	Escribir " ingrese la cantidad de productos fabricados";
	Leer cantproductos;
	
	Si cantproductos >= 1000 Entonces
		Si cantproductos >= 1200 Entonces
			Escribir " su rendimiento es destacado";
		SiNo
			Escribir " su rendimiento es satisfactorio";
		Fin Si
	SiNo
		Escribir " no alcanzo la meta semanal";
	Fin Si
	
	
	
	
	
	
	
	
	
FinAlgoritmo
