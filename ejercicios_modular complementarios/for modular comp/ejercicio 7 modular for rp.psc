// Crea un programa que realice una encuesta a 15 clientes. Cada cliente deberá calificar el servicio del 1 al 5. Al finalizar, deberá mostrar el promedio de satisfacción.

Funcion calificacion <- ingresar_calificacion(i)
    Definir calificacion Como Real;
    Escribir "ingrese la calificacion del cliente: " + ConvertirATexto(i);
    Escribir "califique el servicio del 1 al 5:";
    Leer calificacion;
FinFuncion

Funcion total <- calcular_total(total, calificacion)
    total <- total + calificacion;
FinFuncion

Funcion promedio <- calcular_promedio(total)
    Definir promedio Como Real;
    promedio <- total / 15;
FinFuncion

Funcion mostrar_promedio(promedio)
    Escribir "el promedio de satisfaccion es: " + ConvertirATexto(promedio);
FinFuncion

Algoritmo encuesta
	Definir i Como Entero;
	Para i<-1 Hasta 15 Con Paso 1 Hacer
		calificacion <- ingresar_calificacion(i);
		total <- calcular_total(total, calificacion);
	Fin Para
	promedio <- calcular_promedio(total);
	mostrar_promedio(promedio);
FinAlgoritmo
