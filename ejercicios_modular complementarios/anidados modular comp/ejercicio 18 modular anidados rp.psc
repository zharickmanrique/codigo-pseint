// Desarrolla un programa que permita registrar la producción de una fábrica durante 3 turnos. Utiliza un ciclo Para para recorrer los turnos y un ciclo Mientras para registrar los productos fabricados en cada turno hasta que el encargado decida finalizar el registro. Utiliza Segun para clasificar los productos por tipo y Si/Sino para identificar si cada unidad cumple con los estándares de calidad. Al finalizar, muestra la producción total, los productos aprobados y los rechazados.

Funcion tipo <- ingresar_tipo
	Definir tipo Como Caracter;
	Escribir "ingrese el tipo de producto (A=tipo A, B=tipo B, C=tipo C)";
	Leer tipo;
Fin Funcion

Funcion estandar <- calcular_estandar(tipo, estandar)
	Segun tipo Hacer
		caso "A":
			estandar<-70;
		caso "B":
			estandar<-80;
		caso "C":
			estandar<-60;
	FinSegun
FinFuncion

Funcion calidad <- ingresar_calidad
	Definir calidad Como Real;
	Escribir "ingrese la calidad del producto";
	Leer calidad;
FinFuncion

Funcion totalproduccion <- calcular_totalproduccion(totalproduccion)
	totalproduccion <- totalproduccion + 1;
FinFuncion

Funcion aprobados <- calcular_aprobados(aprobados)
	aprobados <- aprobados + 1;
FinFuncion

Funcion rechazados <- calcular_rechazados(rechazados)
	rechazados <- rechazados + 1;
FinFuncion

Funcion mostrar_resultados(totalproduccion, aprobados, rechazados)
	Escribir "RESULTADOS DE PRODUCCION";
	Escribir "produccion total:" + ConvertirATexto(totalproduccion);
	Escribir "productos aprobados:" + ConvertirATexto(aprobados);
	Escribir "productos rechazados:" + ConvertirATexto(rechazados);
FinFuncion

Algoritmo produccion_fabrica
	Definir i Como Entero;
	Definir respuesta Como Caracter;
	Para i <- 1 Hasta 3 Hacer
		Escribir "turno:" + ConvertirATexto(i);
		
		respuesta<-"si";
		
		Mientras respuesta = "si" Hacer
			tipo <- ingresar_tipo();
			
			estandar <- calcular_estandar(tipo, estandar);
			
			calidad <- ingresar_calidad();
			
			totalproduccion <- calcular_totalproduccion(totalproduccion);
			
			Si calidad >= estandar Entonces
				Escribir "producto aprobado";
				aprobados <- calcular_aprobados(aprobados);
			Sino
				Escribir "producto rechazado";
				rechazados <- calcular_rechazados(rechazados);
			FinSi
			
			Escribir "desea registrar otro producto en este turno? (si/no)";
			Leer respuesta;
		FinMientras
	FinPara
	mostrar_resultados(totalproduccion, aprobados, rechazados);
FinAlgoritmo
