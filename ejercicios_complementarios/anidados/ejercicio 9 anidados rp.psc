Algoritmo ejercicio_9
	// Crea un programa que solicite un código de acceso para ingresar a una zona restringida. Utiliza Repetir/Hasta Que para permitir varios intentos hasta que el usuario ingrese el código correcto o alcance un máximo de 4 intentos. Utiliza Si/Sino para mostrar si el acceso fue permitido o denegado. Al finalizar, informa el resultado del proceso.
    Definir codigo Como Caracter;
	Definir intentos Como Entero;
	
	intentos<-0;
	
	Repetir
		Escribir "ingrese el codigo de acceso";
		Leer codigo;
		
		Si codigo = "1234" Entonces
			Escribir "codigo correcto";
		Sino
			Escribir "codigo incorrecto";
		FinSi
		
		intentos<-intentos + 1
		
	Hasta Que codigo = "1234" O intentos = 4
	
	Si codigo = "1234" Entonces
		Escribir "acceso permitido";
	Sino
		Escribir "acceso denegado";
	FinSi
	
	Escribir "cantidad de intentos realizados:" + ConvertirATexto(intentos);

FinAlgoritmo
