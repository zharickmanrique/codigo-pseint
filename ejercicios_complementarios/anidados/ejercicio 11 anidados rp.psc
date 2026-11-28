Algoritmo ejercicio_11
	// Crea un programa que permita registrar donaciones para una campaña solidaria. Utiliza Repetir/Hasta Que para ingresar los aportes de diferentes personas hasta que se indique que no se desean registrar más donaciones. Utiliza Si/Sino para identificar si cada donación es igual o superior a $100.000. Al finalizar, muestra el total recaudado, la cantidad de donaciones y el aporte más alto.
	Definir respuesta Como Caracter;
	Definir donacion, total, donacionmayor Como Real;
	Definir cantidad Como Entero;
	
	respuesta<-"no ";
	
	Repetir
		Escribir " ingresa el valor de la donacion";
		Leer donacion;
		
		total<-total + donacion;
		cantidad<-cantidad + 1;
		
		Si donacion >= 100000 Entonces
			Escribir "donacion superior a $100000";
		Sino
			Escribir "donacion inferior a $100000";
		FinSi
		
		Si donacion > donacionmayor Entonces
			donacionmayor<-donacion;
		FinSi
		
		Escribir "Desea registrar otra donacion (si/no)";
		Leer respuesta;
		
	Hasta Que respuesta = "no"
	
	Escribir "total recaudado:$" + ConvertirATexto(total);
	Escribir "cantidad de donaciones:" + ConvertirATexto(cantidad);
	Escribir "aporte mas alto:$" + ConvertirATexto(donacionmayor);
FinAlgoritmo
