Algoritmo ejercicio_18
	// Desarrolla un programa que permita registrar la producción de una fábrica durante 3 turnos. Utiliza un ciclo Para para recorrer los turnos y un ciclo Mientras para registrar los productos fabricados en cada turno hasta que el encargado decida finalizar el registro. Utiliza Segun para clasificar los productos por tipo y Si/Sino para identificar si cada unidad cumple con los estándares de calidad. Al finalizar, muestra la producción total, los productos aprobados y los rechazados.
	Definir tipo, respuesta Como Caracter;
	Definir calidad, estandar Como Real;
	Definir totalproduccion, aprobados, rechazados, i Como Entero;
	
	Para i <- 1 Hasta 3 Hacer
		Escribir "turno:" + ConvertirATexto(i);
		
		respuesta<-"si";
		
		Mientras respuesta = "si" Hacer
			Escribir "ingrese el tipo de producto (A=tipo A, B=tipo B, C=tipo C)";
			Leer tipo;
			
			Segun tipo Hacer
				caso "A":
					estandar<-70;
				caso "B":
					estandar<-80;
				caso "C":
					estandar<-60;
			FinSegun
			
			Escribir "ingrese la calidad del producto";
			Leer calidad;
			
			totalproduccion<-totalproduccion + 1;
			
			Si calidad >= estandar Entonces
				Escribir "producto aprobado";
				aprobados<-aprobados + 1;
			Sino
				Escribir "producto rechazado";
				rechazados<-rechazados + 1;
			FinSi
			
			Escribir "desea registrar otro producto en este turno? (si/no)";
			Leer respuesta;
		FinMientras
	FinPara
	
	Escribir "RESULTADOS DE PRODUCCION"
	Escribir "produccion total:" + ConvertirATexto(totalproduccion)
	Escribir "productos aprobados:" + ConvertirATexto(aprobados)
	Escribir "productos rechazados:" + ConvertirATexto(rechazados)
FinAlgoritmo
