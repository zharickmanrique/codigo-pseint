// Desarrolla un programa que permita revisar 5 piezas fabricadas en una industria. Para cada pieza, muestra un menú con las opciones: tornillo, tuerca, engranaje y eje. Utiliza Segun para identificar el tipo de pieza y solicitar su medida. Utiliza Si/Sino para determinar si cumple con las medidas establecidas para cada tipo. Al finalizar, muestra cuántas piezas fueron aprobadas y rechazadas.

Funcion pieza <- elegir_pieza
	Definir pieza Como Caracter;
	Escribir "ingrese el tipo de pieza que deseas revisar(T=tornillo, U=tuerca, G=engranaje, E=eje)";
	Leer pieza;
Fin Funcion

Funcion medidaestablecida <- calcular_medidaestablecida(pieza)
	Definir medidadestablecida Como Entero;
	Segun pieza Hacer
		caso "T":
			medidaestablecida <- 4;
			
		caso "U":
			medidaestablecida <- 2;
			
		caso "G":
			medidaestablecida <- 5;
			
		caso "E":
			medidaestablecida <- 8;
		De Otro Modo:
			Escribir " tipo de pieza invalida";
	FinSegun
FinFuncion

Funcion medidas <- ingresar_medidas
	Definir medidas Como Real;
	Escribir " ingrese la medida de la pieza";
	Leer medidas;
FinFuncion

Funcion aprobadas <- calcular_aprobadas(aprobadas)
	aprobadas <- aprobadas + 1;
FinFuncion

Funcion rechazadas <- calcular_rechazdas(rechazadas)
	rechazadas <- rechazadas + 1;
FinFuncion

funcion mostrar_resultados(aprobadas, rechazadas)
	Escribir "piezas aprobadas:" + ConvertirATexto(aprobadas);
	Escribir "piezas rechazadas:" + ConvertirATexto(rechazadas);
FinFuncion

Algoritmo piezas_fabricadas
	Definir i Como Entero
	Para i<-1 Hasta 5 Con Paso 1 Hacer
		pieza <- elegir_pieza();
		medidaestablecida <- calcular_medidaestablecida(pieza);
		
		medidas <- ingresar_medidas();
		
		Si medidas = medidaestablecida Entonces
			Escribir "pieza aprobada";
			aprobadas <- calcular_aprobadas(aprobadas);
		Sino
			Escribir "pieza rechazada";
			rechazadas <- calcular_rechazdas(rechazadas);
		FinSi
	FinPara
	mostrar_resultados(aprobadas, rechazadas);
FinAlgoritmo
