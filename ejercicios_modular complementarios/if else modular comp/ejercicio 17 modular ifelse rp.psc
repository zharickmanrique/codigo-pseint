//Desarrolla un programa en PSeInt que solicite la cantidad de productos fabricados por un trabajador durante la semana y evalúe su rendimiento. Si fabrica menos de 1000 productos, debe informar que no alcanzó la meta semanal. Si fabrica entre 1000 y 1199 productos, debe indicar que su rendimiento es satisfactorio. Finalmente, si fabrica 1200 productos o más, debe informar que su rendimiento es destacado.

Funcion cantproductos <- ingresar_cantproductos
	Definir cantproductos Como Entero;
	Escribir " ingrese la cantidad de productos fabricados";
	Leer cantproductos;
Fin Funcion

Funcion mostrar_destacado
	Escribir " su rendimiento es destacado";
FinFuncion

Funcion mostrar_satisfactorio
	Escribir " su rendimiento es satisfactorio";
FinFuncion

Funcion mostrar_meta
	Escribir " no alcanzo la meta semanal";
FinFuncion

Algoritmo productos_fabricados
	cantproductos <- ingresar_cantproductos();
	Si cantproductos >= 1000 Entonces
		Si cantproductos >= 1200 Entonces
			mostrar_destacado();
		SiNo
			mostrar_satisfactorio();
		Fin Si
	SiNo
		mostrar_meta();
	Fin Si
	
FinAlgoritmo
