Algoritmo ejercicio_8
	// Desarrolla un programa que permita registrar solicitudes de una empresa mientras el usuario desee continuar. Utiliza Segun para clasificar las solicitudes en: soporte técnico, mantenimiento, información y reclamaciones. Utiliza Si/Sino para determinar si cada solicitud debe atenderse de manera urgente según su tiempo de espera, considerando urgente aquella que lleve más de 48 horas sin resolverse. Al finalizar, muestra la cantidad de solicitudes por categoría y cuántas son urgentes.
	Definir respuesta, solicitud Como Caracter;
	Definir horas, soporte, mantenimiento, informacion, reclamaciones, urgentes Como Entero;
	
	respuesta<-"si";
	
	Mientras respuesta = "si" Hacer
		Escribir "ingrese el tipo de solicitud que desea registrar (S= soporte tecnico, M= mantenimiento, I= informacion, R= reclamaciones)";
		Leer solicitud;
		
		Segun solicitud Hacer
			Caso "S":
				Escribir "solicitud de soporte tecnico registrada";
				soporte<-soporte + 1;
				
			Caso "M":
				Escribir "solicitud de mantenimiento registrada";
				mantenimiento<-mantenimiento + 1;
				
			Caso "I":
				Escribir "solicitud de informacion registrada";
				informacion<-informacion + 1;
				
			Caso "R":
				Escribir "solicitud de reclamaciones registrada";
				reclamaciones<-reclamaciones + 1;
				
			De Otro Modo:
				Escribir "tipo de solicitud no valido";
		FinSegun
		
		Escribir "ingrese las horas que lleva sin resolver la solicitud";
		Leer horas;
		
		Si horas > 48 Entonces
			Escribir "la solicitud debe atenderse de manera urgente";
			urgentes<-urgentes + 1;
		Sino
			Escribir "la solicitud no es urgente";
		FinSi
		
		Escribir "desea seguir ingresando solicitudes (si/no)";
		Leer respuesta;
	FinMientras
	
	Escribir "cantidad de solicitudes de soporte tecnico:" + ConvertirATexto(soporte);
	Escribir "cantidad de solicitudes de mantenimiento:" + ConvertirATexto(mantenimiento);
	Escribir "cantidad de solicitudes de informacion:" + ConvertirATexto(informacion);
	Escribir "cantidad de solicitudes de reclamaciones:" + ConvertirATexto(reclamaciones);
	Escribir "cantidad de solicitudes urgentes:" + ConvertirATexto(urgentes);

FinAlgoritmo
