// Una institución educativa necesita registrar la asistencia de un estudiante a sus clases. En cada registro, el usuario deberá indicar si el estudiante asistió o faltó. El proceso continuará mientras no se hayan registrado diez clases. Al finalizar, el programa deberá mostrar el número de asistencias, el número de inasistencias y el porcentaje de asistencia.

Funcion opciontipo <- ingresar_asistencia
	Definir opciontipo Como Caracter;
	Escribir " ingrese su asistencia a clase: ( A= asistio, F= falto)";
	Leer opciontipo;
Fin Funcion

Funcion asistencias <- calcular_asistencias(asistencias)
    asistencias <- asistencias + 1;
FinFuncion

Funcion inasistencias <- calcular_inasistencias(inasistencias)
    inasistencias <- inasistencias + 1;
FinFuncion

Funcion porcentaje <- calcular_porcentaje(asistencias)
    Definir porcentaje Como Real;
    porcentaje <- (asistencias / 10) * 100;
FinFuncion

Funcion mostrar_resultados(asistencias, inasistencias, porcentaje)
    Escribir "El numero de asistencias es: " + ConvertirATexto(asistencias);
    Escribir "El numero de inasistencias es: " + ConvertirATexto(inasistencias);
    Escribir "El porcentaje de asistencias es: " + ConvertirATexto(porcentaje) + " %";
FinFuncion

Algoritmo asistencias_clases
	Definir clases Como Entero;
	Mientras clases < 10 Hacer
        opciontipo <- ingresar_asistencia();
		
        Segun opciontipo Hacer
            Caso "A":
                asistencias <- calcular_asistencias(asistencias);
                clases <- clases + 1;
            Caso "F":
                inasistencias <- calcular_inasistencias(inasistencias);
                clases <- clases + 1;
            De Otro Modo:
                Escribir "Opcion invalida"
        FinSegun
    FinMientras
    porcentaje <- calcular_porcentaje(asistencias);
    mostrar_resultados(asistencias, inasistencias, porcentaje);
	
FinAlgoritmo
