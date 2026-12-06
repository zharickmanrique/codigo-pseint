// Crea un programa que permita registrar donaciones para una campaña solidaria. Utiliza Repetir/Hasta Que para ingresar los aportes de diferentes personas hasta que se indique que no se desean registrar más donaciones. Utiliza Si/Sino para identificar si cada donación es igual o superior a $100.000. Al finalizar, muestra el total recaudado, la cantidad de donaciones y el aporte más alto.

Funcion donacion <- ingresar_donacion
	Definir donacion Como Real;
	Escribir " ingresa el valor de la donacion";
	Leer donacion;
Fin Funcion

Funcion total <- calcular_total(total, donacion)
	total <- total + donacion;
FinFuncion

Funcion cantidad <- calcular_cantidad(cantidad)
	cantidad <- cantidad + 1;
FinFuncion

Funcion validar_donacion(donacion)
	Si donacion >= 100000 Entonces
		Escribir "donacion superior a $100000";
	Sino
		Escribir "donacion inferior a $100000";
	FinSi
FinFuncion

Funcion donacionmayor <- validar_donacionmayor(donacionmayor, donacion)
	Si donacion > donacionmayor Entonces
		donacionmayor <- donacion;
	FinSi
FinFuncion

Funcion mostrar_resultados(total, cantidad, donacionmayor)
	Escribir "total recaudado:$" + ConvertirATexto(total);
	Escribir "cantidad de donaciones:" + ConvertirATexto(cantidad);
	Escribir "aporte mas alto:$" + ConvertirATexto(donacionmayor);
FinFuncion

Algoritmo donaciones_campaña
	Definir respuesta Como Caracter;
	respuesta <- "no";
	Repetir
		donacion <- ingresar_donacion();
		total <- calcular_total(total, donacion);
		cantidad <- calcular_cantidad(cantidad);
		
		validar_donacion(donacion);
		
		donacionmayor <- validar_donacionmayor(donacionmayor, donacion);
		
		Escribir "desea registrar otra donacion (si/no)";
		Leer respuesta;
		
	Hasta Que respuesta = "no"
	mostrar_resultados(total, cantidad, donacionmayor);
FinAlgoritmo
