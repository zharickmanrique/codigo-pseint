Algoritmo ejercicio_12
	// Desarrolla un programa que permita registrar participantes de una competencia de atletismo. Solicita el tiempo que tarda cada participante en completar una prueba. Utiliza Repetir/Hasta Que para registrar participantes hasta que el usuario decida finalizar. Utiliza Si/Sino para determinar si el tiempo fue inferior a 15 minutos y clasificarlo como destacado o regular. Al finalizar, muestra el promedio de los tiempos y la cantidad de participantes destacados.
	Definir respuesta Como Caracter;
	Definir tiempo, suma, promedio Como Real;
	Definir cantidad, destacados Como Entero;
	
	respuesta<-"no";
	
	Repetir
		Escribir "ingrese el tiempo que tarda cada participante";
		Leer tiempo;
		
		cantidad<-cantidad + 1;
		suma<-suma + tiempo;
		
		Si tiempo < 15 Entonces
			Escribir " tiempo destacado";
			destacados<-destacados + 1;
		SiNo
			Escribir " tiempo regular";
		Fin Si
		
		Escribir "desea registrar otro participante (si/no)";
		Leer respuesta;
	Hasta Que respuesta = "no"
	
	promedio<-suma / cantidad;
	
	Escribir "promedio de los tiempos:" + ConvertirATexto(promedio) + " min";
	Escribir "cantidad de participantes destacados:" + ConvertirATexto(destacados);
	Escribir "cantidad total de participantes:" + ConvertirATexto(cantidad);

FinAlgoritmo
