// Una institución educativa necesita un programa que permita seleccionar el nivel de formación al que desea ingresar un estudiante: preescolar, primaria, secundaria o educación media. Según la opción seleccionada, el programa deberá mostrar el nivel correspondiente y el valor de la matrícula.

Funcion nivel <- ingresar_nivel
	Definir nivel Como Caracter;
	Escribir " seleccione el nivel de formacion (P= preescolar, A= primaria, S= secundaria, E= educacion media)";
	Leer nivel;
FinFuncion

Funcion matricula <- calcular_matricula(nivel)
	Definir matricula Como Real;
	Segun nivel Hacer
		caso "P":
			matricula <- 80000;
		caso "A":
			matricula <- 100000;
		caso "S":
			matricula <- 150000;
		caso "E":
			matricula <- 200000;
	FinSegun
FinFuncion

Funcion mostrar_preescolar(matricula)
	Escribir " el nivel seleccionado es: preescolar";
	Escribir " el valor de la matricula es: " + ConvertirATexto(matricula);
FinFuncion

Funcion mostrar_primaria(matricula)
	Escribir " el nivel seleccionado es: primaria";
	Escribir " el valor de la matricula es: " + ConvertirATexto(matricula);
FinFuncion

Funcion mostrar_secundaria(matricula)
	Escribir " el nivel seleccionado es: secundaria";
	Escribir " el valor de la matricula es: " + ConvertirATexto(matricula);
FinFuncion

Funcion mostrar_educacion_media(matricula)
	Escribir " el nivel seleccionado es: educacion media";
	Escribir " el valor de la matricula es: " + ConvertirATexto(matricula);
FinFuncion

Funcion nivel_invalido
	Escribir " nivel de formacion no valido";
FinFuncion

Algoritmo niveles_estudio
	nivel <- ingresar_nivel();
	Segun nivel Hacer
		caso "P":
			matricula <- calcular_matricula(nivel);
			mostrar_preescolar(matricula);
		caso "A":
			matricula <- calcular_matricula(nivel);
			mostrar_primaria(matricula);
		caso "S":
			matricula <- calcular_matricula(nivel);
			mostrar_secundaria(matricula);
		caso "E":
			matricula <- calcular_matricula(nivel);
			mostrar_educacion_media(matricula);
		De Otro Modo:
			nivel_invalido()
	FinSegun
FinAlgoritmo