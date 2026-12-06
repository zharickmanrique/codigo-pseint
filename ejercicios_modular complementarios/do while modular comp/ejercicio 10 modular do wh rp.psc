// Desarrolla un programa que permita registrar la cantidad de litros de agua ahorrados diariamente. El usuario debe ingresar los litros ahorrados en cada día y el programa debe acumularlos. El registro terminará cuando el usuario decida finalizar. Al finalizar, muestra el total de litros ahorrados y la cantidad de días registrados.

Funcion litros <- ingresar_litros
	Definir litros Como Real;
	Escribir " ingrese la cantidad de litros de agua ahorrados";
	Leer litros;
Fin Funcion

Funcion totalLitros <- calcular_totalLitros(totalLitros, litros)
	totalLitros <- totalLitros + Litros;
FinFuncion

Funcion cantidad <- calcular_cantidad(cantidad)
	cantidad <- cantidad + 1;
FinFuncion

Funcion mostrar_resultados(totalLitros, cantidad)
	Escribir " total de litros ahorrados:" + ConvertirATexto(totalLitros) + " Lt";
	Escribir " cantidad de dias registrados:" + ConvertirATexto(cantidad);
FinFuncion

Algoritmo litros_ahorrados
	Definir respuesta Como Caracter
	respuesta <- "no"
	Repetir
		litros <- ingresar_litros();
		totalLitros <- calcular_totalLitros(totalLitros, litros);
		cantidad <- calcular_cantidad(cantidad);
		
		Escribir " desea seguir agregando otro dia (si/no)";
		Leer respuesta;
	Hasta Que respuesta = "no"
	mostrar_resultados(totalLitros, cantidad);
	
FinAlgoritmo
