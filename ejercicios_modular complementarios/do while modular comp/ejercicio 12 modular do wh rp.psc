// Desarrolla un programa que permita registrar los resultados de una prueba de conducción. El usuario debe ingresar el nombre del participante y su puntuación entre 0 y 100. El proceso continuará hasta registrar 8 participantes. Al finalizar, muestra el promedio de las puntuaciones y cuántos participantes aprobaron, teniendo en cuenta que se aprueba con 70 puntos o más.

Funcion nombre <- ingresar_nombre
	Definir nombre Como Caracter;
	Escribir " ingrese el nombre del participante";
	Leer nombre;
Fin Funcion

Funcion puntuacion <- ingresar_puntuacion
	Definir puntuacion Como Real;
	Escribir " ingrese la puntuacion obtenida (0,100)";
	Leer puntuacion;
FinFuncion

Funcion total <- calcular_total(total, puntuacion)
	total <- total + puntuacion;
FinFuncion

Funcion participantes <- calcular_participantes(participantes)
	participantes <- participantes + 1;
FinFuncion

Funcion aprobados <- validar_aprobados(puntuacion, aprobados)
	Si puntuacion >= 70  Entonces
		aprobados <- aprobados + 1;
		Escribir " participante aprobado";
	SiNo
		Escribir " participante no aprobado";
	Fin Si
FinFuncion

Funcion promedio <- calcular_promedio(total, participantes)
	Definir promedio Como Real;
	promedio <- total / participantes;
FinFuncion

Funcion mostrar_resultados(promedio, aprobados)
	Escribir " el promedio de las puntuaciones es:" + ConvertirATexto(promedio);
	Escribir " cantidad de aprobados es:" + ConvertirATexto(aprobados);
FinFuncion

Algoritmo prueba_conduccion
	Repetir
		nombre <- ingresar_nombre();
		puntuacion <- ingresar_puntuacion();
		
		total <- calcular_total(total, puntuacion);
		participantes <- calcular_participantes(participantes);
		
		aprobados <- validar_aprobados(puntuacion, aprobados);
	Hasta Que participantes = 8
	
	promedio <- calcular_promedio(total, participantes);
	mostrar_resultados(promedio, aprobados);
	
FinAlgoritmo
