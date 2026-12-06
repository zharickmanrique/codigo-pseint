// Crea un programa que permita registrar estudiantes en diferentes cursos. Utiliza un ciclo Mientras para permitir registrar estudiantes hasta que el usuario decida finalizar. Para cada estudiante, muestra un menú con Segun para seleccionar entre programación, inglés, contabilidad y diseño gráfico. Utiliza Si/Sino para verificar si el estudiante cumple con la edad mínima de 16 años. Al finalizar, muestra la cantidad de inscritos en cada curso y los estudiantes rechazados.

Funcion curso <- ingresar_curso
	Definir curso Como Caracter;
	Escribir "ingrese el curso (P=programacion, I=ingles, C=contabilidad, D=diseño grafico)";
	Leer curso;
FinFuncion

Funcion edad <- ingresar_edad
	Definir edad Como Entero;
	Escribir "ingrese la edad del estudiante";
	Leer edad;
FinFuncion

Funcion programacion <- calcular_programacion(programacion)
	programacion <- programacion + 1;
FinFuncion

Funcion ingles <- calcular_ingles(ingles)
	ingles <- ingles + 1;
FinFuncion

Funcion contabilidad <- calcular_contabilidad(contabilidad)
	contabilidad <- contabilidad + 1;
FinFuncion

Funcion diseño <- calcular_diseño(diseño)
	diseño <- diseño + 1;
FinFuncion

Funcion rechazados <- calcular_rechazados(rechazados)
	rechazados <- rechazados + 1;
FinFuncion

Funcion mostrar_resultados(programacion, ingles, contabilidad, diseño, rechazados)
	Escribir "RESULTADOS DE INSCRIPCIONES";
	Escribir "inscritos en programacion: " + ConvertirATexto(programacion);
	Escribir "inscritos en ingles: " + ConvertirATexto(ingles);
	Escribir "inscritos en contabilidad: " + ConvertirATexto(contabilidad);
	Escribir "inscritos en diseño grafico: " + ConvertirATexto(diseño);
	Escribir "estudiantes rechazados: " + ConvertirATexto(rechazados);
FinFuncion

Algoritmo registro_estudiantes
	Definir respuesta Como Caracter;
	Definir programacion, ingles, contabilidad, diseño, rechazados Como Entero;
	
	respuesta <- "si";
	
	Mientras respuesta = "si" Hacer
		curso <- ingresar_curso();
		edad <- ingresar_edad();
		
		Si edad >= 16 Entonces
			Segun curso Hacer
				Caso "P":
					programacion <- calcular_programacion(programacion);
					Escribir "inscripcion aprobada en programacion";
				Caso "I":
					ingles <- calcular_ingles(ingles);
					Escribir "inscripcion aprobada en ingles";
				Caso "C":
					contabilidad <- calcular_contabilidad(contabilidad);
					Escribir "inscripcion aprobada en contabilidad";
				Caso "D":
					diseño <- calcular_diseño(diseño);
					Escribir "inscripcion aprobada en diseño grafico";
				De Otro Modo:
					Escribir "curso no valido";
			FinSegun
		SiNo
			Escribir "estudiante rechazado por no cumplir la edad minima";
			rechazados <- calcular_rechazados(rechazados);
		FinSi
		
		Escribir "desea registrar otro estudiante? (si/no)";
		Leer respuesta;
	FinMientras
	
	mostrar_resultados(programacion, ingles, contabilidad, diseño, rechazados);
FinAlgoritmo