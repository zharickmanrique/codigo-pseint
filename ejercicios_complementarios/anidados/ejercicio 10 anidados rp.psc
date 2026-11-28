Algoritmo ejercicio_10
	// Desarrolla un programa que permita registrar mediciones del nivel de pH del agua. Utiliza Repetir/Hasta Que para ingresar varias mediciones hasta que el usuario decida terminar. Utiliza Si/Sino para clasificar cada medición: ácida (menor que 7), neutra (igual a 7) o alcalina (mayor que 7). Al finalizar, muestra la cantidad de mediciones de cada clasificación y el promedio del pH registrado.
	Definir ph, suma, promedio Como Real;
	Definir respuesta, tipo Como Caracter;
	Definir acidas, neutras, alcalinas, cantidad Como Entero;
	
	respuesta<-"no";
	
	Repetir
		Escribir " ingresa el nivel de pH del agua";
		Leer ph;
		
		cantidad<-cantidad + 1;
		suma<-suma + ph;
		
		Si ph < 7 Entonces
			Escribir "la medicion es acida";
			acidas<-acidas + 1;
		Sino
			Si ph = 7 Entonces
				Escribir "la medicion es neutra";
				neutras<-neutras + 1;
			Sino
				Escribir "la medicion es alcalina";
				alcalinas<-alcalinas + 1;
			FinSi
		FinSi
		
		Escribir "desea registrar otra medicion (si/no)";
		Leer respuesta;
	Hasta Que respuesta = "no"
	
	promedio<-suma / cantidad;
	
	Escribir "cantidad de mediciones acidas:" + ConvertirATexto(acidas);
	Escribir "cantidad de mediciones neutras:" + ConvertirATexto(neutras);
	Escribir "cantidad de mediciones alcalinas:" + ConvertirATexto(alcalinas);
	Escribir "promedio del pH registrado:" + ConvertirATexto(promedio);
	
FinAlgoritmo
