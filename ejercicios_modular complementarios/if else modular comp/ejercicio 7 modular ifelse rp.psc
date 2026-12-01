// un sitema debe academico debe solicitar tres calificaciones de un estudiante, calcular el promedio y determinar si aprobo la asignatura con una nota minima de 3.0 o si la reprobo

Funcion nota1 <- ingresar_nota1
	Definir nota1 como real;
	Escribir " ingresa la primera calificacion";
	Leer nota1;
Fin Funcion

Funcion nota2 <- ingresar_nota2
	Definir nota2 como real;
	Escribir "ingresa la segunda calificacion";
	Leer nota2;
Fin Funcion

Funcion nota3 <- ingresar_nota3
	Definir nota3 como real;
	Escribir "ingresa la tercera calificacion";
	Leer nota3;
Fin Funcion

Funcion promedio <- calcular_promedio(nota1, nota2, nota3)
	Definir promedio Como Real;
	promedio <- nota1 + nota2 + nota3 / 3;
FinFuncion

Funcion mostrar_promedio(promedio)
	Escribir "el promedio de las calificaciones es:" + ConvertirATexto(promedio);
FinFuncion

Funcion validar_promedio(promedio)
	Si promedio >= 3.0  Entonces
		Escribir " aprobado";
	SiNo
		Escribir " reprobado";
	Fin Si
FinFuncion

Algoritmo sistema_academico
	nota1 <- ingresar_nota1();
	nota2 <- ingresar_nota2();
	nota3 <- ingresar_nota3();
	promedio <- calcular_promedio(nota1, nota2, nota3);
	mostrar_promedio(promedio);
	validar_promedio(promedio);
FinAlgoritmo
