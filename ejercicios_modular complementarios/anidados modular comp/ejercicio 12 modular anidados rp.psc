// Desarrolla un programa que permita registrar participantes de una competencia de atletismo. Solicita el tiempo que tarda cada participante en completar una prueba. Utiliza Repetir/Hasta Que para registrar participantes hasta que el usuario decida finalizar. Utiliza Si/Sino para determinar si el tiempo fue inferior a 15 minutos y clasificarlo como destacado o regular. Al finalizar, muestra el promedio de los tiempos y la cantidad de participantes destacados.

Funcion tiempo <- ingresar_tiempo
	Definir tiempo Como Real;
	Escribir "ingrese el tiempo que tarda cada participante";
	Leer tiempo;
Fin Funcion

Funcion cantidad <- calcular_cantidad(cantidad)
	cantidad <- cantidad + 1;
FinFuncion

Funcion suma <- calcular_suma(suma, tiempo)
	suma <- suma + tiempo;
FinFuncion

Funcion destacados <- validar_destacados(tiempo, destacados)
	Si tiempo < 15 Entonces
		Escribir " tiempo destacado";
		destacados <- destacados + 1;
	SiNo
		Escribir " tiempo regular";
	Fin Si
FinFuncion

Funcion promedio <- calcular_promedio(suma, cantidad)
	Definir promedio Como Real;
	promedio <- suma / cantidad;
FinFuncion

Funcion mostrar_resultados(promedio, destacados, cantidad)
	Escribir "promedio de los tiempos:" + ConvertirATexto(promedio) + " min";
	Escribir "cantidad de participantes destacados:" + ConvertirATexto(destacados);
	Escribir "cantidad total de participantes:" + ConvertirATexto(cantidad);
FinFuncion

Algoritmo participantes_atletismo
	Definir respuesta Como Caracter;
	respuesta <- "no";
	Repetir
		tiempo <- ingresar_tiempo();
		cantidad <- calcular_cantidad(cantidad);
		suma <- calcular_suma(suma, tiempo);
		
		destacados <- validar_destacados(tiempo, destacados);
		
		Escribir "desea registrar otro participante (si/no)";
		Leer respuesta;
	Hasta Que respuesta = "no"
	promedio <- calcular_promedio(suma, cantidad);
	mostrar_resultados(promedio, destacados, cantidad);
	
FinAlgoritmo
