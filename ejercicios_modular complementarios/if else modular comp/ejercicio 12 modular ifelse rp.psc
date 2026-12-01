// Una institución debe registrar el número de clases asistidas y el total de clases programadas. El sistema debe calcular el porcentaje de asistencia. Si el estudiante alcanza mas del 70 %, clasifica su asistencia como alta; si no alcanza el 70 %, debe informar que no cumple con el mínimo establecido.

Funcion clasesasistidas <- ingresar_clasesasistidas
	Definir clasesasistidas Como Entero;
	Escribir "ingrese el numero de clases asistidas";
	Leer clasesasistidas;
Fin Funcion

Funcion clasesprogramadas <- ingresar_clasesprogramadas
	Definir clasesprogramadas Como Entero;
	Escribir " ingrese el numero de clases programadas";
	Leer clasesprogramadas;
FinFuncion

Funcion porcentaje <- calcular_porcentaje(clasesasistidas, clasesprogramadas)
	Definir porcentaje Como Real;
	porcentaje <- (clasesasistidas / clasesprogramadas) * 100;
FinFuncion

Funcion mostrar_porcentaje(porcentaje)
	Escribir " el porcentaje de asistencia es:" + ConvertirATexto(porcentaje) + "%";
FinFuncion

Funcion validar_porcentaje(porcentaje)
	Si porcentaje >= 70 Entonces
		Escribir " la clasificacion de su asistencia es alta";
		
	SiNo
		Escribir " no cumple con el minimo establecido";
    FinSi
FinFuncion

Algoritmo porcentaje_clases
	clasesasistidas <- ingresar_clasesasistidas();
	clasesprogramadas <- ingresar_clasesprogramadas();
	porcentaje <- calcular_porcentaje(clasesasistidas, clasesprogramadas);
	mostrar_porcentaje(porcentaje);
	validar_porcentaje(porcentaje);
FinAlgoritmo
