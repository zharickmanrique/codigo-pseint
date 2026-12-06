// Crea un programa que registre la asistencia de 20 estudiantes. El usuario deberá indicar si cada estudiante asistió o faltó. Al finalizar, deberá mostrar la cantidad de asistentes y ausentes

Funcion asistencia <- ingresar_asistencia
	Definir asistencia Como Caracter;
	Escribir " ingrese A si asistio o F si se ausento";
	Leer asistencia;
Fin Funcion

Funcion mostrar_asistencia
	Escribir " el estudiante asistio";
FinFuncion

Funcion asistentes <- calcular_asistentes(asistentes)
	asistentes <- asistentes + 1;
FinFuncion

Funcion mostrar_ausencia
	Escribir " el estudiante se ausento";
FinFuncion

Funcion ausentes <- calcular_ausentes(ausentes)
	ausentes <- ausentes + 1;
FinFuncion

Funcion mostrar_resultados(asistentes, ausentes)
	Escribir " cantidad de asistentes:" + ConvertirATexto(asistentes);
	Escribir " cantidad de ausentes:" + ConvertirATexto(ausentes);
FinFuncion

Algoritmo registro_asistencias
	Definir i Como Entero
	Para i<-1 Hasta 20 Con Paso 1 Hacer
		asistencia <- ingresar_asistencia();
		
		Si asistencia = "A" Entonces
			mostrar_asistencia();
			asistentes <- calcular_asistentes(asistentes);
		SiNo
			mostrar_ausencia();
			ausentes <- calcular_ausentes(ausentes);
		Fin Si
	Fin Para
	mostrar_resultados(asistentes, ausentes);
	
FinAlgoritmo
