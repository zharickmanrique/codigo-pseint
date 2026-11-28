Algoritmo ejercicio_17
	// Crea un programa que permita registrar estudiantes en diferentes cursos. Utiliza un ciclo Mientras para permitir registrar estudiantes hasta que el usuario decida finalizar. Para cada estudiante, muestra un menú con Segun para seleccionar entre programación, inglés, contabilidad y diseño gráfico. Utiliza Si/Sino para verificar si el estudiante cumple con la edad mínima de 16 años. Al finalizar, muestra la cantidad de inscritos en cada curso y los estudiantes rechazados.
	Definir curso, respuesta Como Caracter;
	Definir edad Como Entero;
	Definir programacion, ingles, contabilidad, diseño, rechazados Como Entero;
	
	respuesta<-"si";
	
	Mientras respuesta = "si" Hacer
		Escribir "ingrese el curso al que desea inscribirse (P=programacion, I=ingles, C=contabilidad, D=diseño grafico)";
		Leer curso;
		
		Escribir "ingrese la edad del estudiante";
		Leer edad;
		
		Si edad >= 16 Entonces
			Segun curso Hacer
				caso "P":
					programacion<-programacion + 1;
					Escribir "inscripcion aprobada en programacion";
				caso "I":
					ingles<-ingles + 1;
					Escribir "inscripcion aprobada en ingles";
				caso "C":
					contabilidad<-contabilidad + 1;
					Escribir "inscripcion aprobada en contabilidad";
				caso "D":
					diseño<-diseño + 1;
					Escribir "inscripcion aprobada en diseño grafico";
			FinSegun
		Sino
			Escribir "estudiante rechazado por no cumplir la edad minima";
			rechazados<-rechazados + 1;
		FinSi
		
		Escribir "desea registrar otro estudiante? (si/no)";
		Leer respuesta;
	FinMientras
	
	Escribir "RESULTADOS DE INSCRIPCIONES";
	Escribir "inscritos en programacion:" + ConvertirATexto(programacion);
	Escribir "inscritos en ingles:" + ConvertirATexto(ingles);
	Escribir "inscritos en contabilidad:" + ConvertirATexto(contabilidad);
	Escribir "inscritos en diseno grafico:" + ConvertirATexto(diseno);
	Escribir "estudiantes rechazados:" + ConvertirATexto(rechazados);
	
FinAlgoritmo
