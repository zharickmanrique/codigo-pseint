Funcion resultado <- ingresar_resultado
	Definir resultado Como caracter;
	Escribir "ingrese el resultado del partido (G=ganado, P=perdido, E=empatado)";
	Leer resultado;
Fin Funcion

Funcion puntos <- calcular_puntos(resultado)
	Definir puntos Como Entero;
	Segun resultado Hacer
		caso "G":
			puntos <- 3;
		caso "P":
			puntos <- 0;
		caso "E":
			puntos<- 1;
		De Otro Modo:
			Escribir "resultados no validos";
	Fin Segun	
FinFuncion

Funcion mostrar_resultado(resultado)
	Segun resultado Hacer
		caso "G":
			Escribir "resultado: partido ganado";
		caso "P":
			Escribir " resultado: partido perdido" ;
		caso "E":
			Escribir " resultado: partido empatado" ;
		De Otro Modo:
			Escribir "resultados no validos";
	Fin Segun	
FinFuncion

Funcion mostrar_puntos(resultado, puntos )
	Segun resultado Hacer
		caso "G":
			Escribir "puntos obtenidos: " + ConvertirATexto(puntos);
			Escribir "clasificacion actual: " + ConvertirATexto(puntos) "puntos";
		caso "P":
			Escribir "puntos obtenidos: "  + ConvertirATexto(puntos);
			Escribir "clasificacion actual: " + ConvertirATexto(puntos) "puntos";
		caso "E":
			Escribir "puntos obtenidos: " + ConvertirATexto(puntos);
			Escribir "clasificacion actual: " + ConvertirATexto(puntos) "puntos";
		De Otro Modo:
			Escribir "resultados no validos";
	Fin Segun	
FinFuncion

Algoritmo campeonato_deportivo
	resultado <- ingresar_resultado();
	puntos <- calcular_puntos(resultado);
	mostrar_resultado(resultado);
	mostrar_puntos(resultado, puntos);
FinAlgoritmo
