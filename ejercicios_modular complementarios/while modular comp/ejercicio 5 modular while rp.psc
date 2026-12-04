// Un docente necesita registrar las calificaciones de un estudiante para calcular su promedio. El programa deberá solicitar las notas una por una y acumularlas. El registro continuará mientras todavía falten calificaciones para completar las cinco evaluaciones. Al terminar, deberá mostrar el promedio obtenido por el estudiante.

Funcion nota <- ingresar_nota
	Definir nota Como Real;
	Escribir " ingrese su nota";
	Leer nota;
Fin Funcion

Funcion suma <- calcular_suma(suma, nota)
	suma <- suma + nota;
FinFuncion

Funcion contador <- calcular_contador(contador)
	contador <- contador + 1;
FinFuncion

Funcion promedio <- calcular_promedio(suma)
	Definir promedio Como Real;
	promedio <- suma / 5;
FinFuncion

Funcion mostrar_promedio(promedio)
	Escribir " el promedio del estudiante es:" + ConvertirATexto(promedio);
FinFuncion

Algoritmo calificaciones
	
	Mientras contador < 5  Hacer
		nota <- ingresar_nota();
		suma <- calcular_suma(suma, nota);
		contador <- calcular_contador(contador);
	Fin Mientras
	
	promedio <- calcular_promedio(suma);
	mostrar_promedio(promedio);
	
FinAlgoritmo
