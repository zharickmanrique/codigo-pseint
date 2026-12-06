// Desarrolla un programa que permita registrar solicitudes de una empresa mientras el usuario desee continuar. Utiliza Segun para clasificar las solicitudes en: soporte técnico, mantenimiento, información y reclamaciones. Utiliza Si/Sino para determinar si cada solicitud debe atenderse de manera urgente según su tiempo de espera, considerando urgente aquella que lleve más de 48 horas sin resolverse. Al finalizar, muestra la cantidad de solicitudes por categoría y cuántas son urgentes.

Funcion solicitud <- ingresar_solicitud
    Definir solicitud Como Caracter;
    Escribir "ingrese el tipo de solicitud (S= soporte tecnico, M= mantenimiento, I= informacion, R= reclamaciones)";
    Leer solicitud;
FinFuncion

Funcion horas <- ingresar_horas
    Definir horas Como Entero;
    Escribir "ingrese las horas que lleva sin resolver la solicitud";
    Leer horas;
FinFuncion

Funcion soporte <- calcular_soporte(soporte)
    soporte <- soporte + 1;
FinFuncion

Funcion mantenimiento <- calcular_mantenimiento(mantenimiento)
    mantenimiento <- mantenimiento + 1;
FinFuncion

Funcion informacion <- calcular_informacion(informacion)
    informacion <- informacion + 1;
FinFuncion

Funcion reclamaciones <- calcular_reclamaciones(reclamaciones)
    reclamaciones <- reclamaciones + 1;
FinFuncion

Funcion urgentes <- calcular_urgentes(urgentes)
    urgentes <- urgentes + 1;
FinFuncion

Funcion mostrar_urgente
    Escribir "la solicitud debe atenderse de manera urgente";
FinFuncion

Funcion mostrar_nourgente
    Escribir "la solicitud no es urgente";
FinFuncion

Funcion mostrar_resultados(soporte, mantenimiento, informacion, reclamaciones, urgentes)
    Escribir "cantidad de solicitudes de soporte tecnico: " + ConvertirATexto(soporte);
    Escribir "cantidad de solicitudes de mantenimiento: " + ConvertirATexto(mantenimiento);
    Escribir "cantidad de solicitudes de informacion: " + ConvertirATexto(informacion);
    Escribir "cantidad de solicitudes de reclamaciones: " + ConvertirATexto(reclamaciones);
    Escribir "cantidad de solicitudes urgentes: " + ConvertirATexto(urgentes);
FinFuncion

Algoritmo registro_solicitudes
    Definir respuesta Como Caracter;
    Definir soporte, mantenimiento, informacion, reclamaciones, urgentes Como Entero;
	
    respuesta <- "si"
	
    Mientras respuesta = "si" Hacer
		
        solicitud <- ingresar_solicitud();
		
        Segun solicitud Hacer
            Caso "S":
                Escribir "solicitud de soporte tecnico registrada";
                soporte <- calcular_soporte(soporte);
				
            Caso "M":
                Escribir "solicitud de mantenimiento registrada";
                mantenimiento <- calcular_mantenimiento(mantenimiento);
				
            Caso "I":
                Escribir "solicitud de informacion registrada"
                informacion <- calcular_informacion(informacion);
				
            Caso "R":
                Escribir "solicitud de reclamaciones registrada"
                reclamaciones <- calcular_reclamaciones(reclamaciones);
				
            De Otro Modo:
                Escribir "tipo de solicitud no valido";
        FinSegun
		
        horas <- ingresar_horas();
		
        Si horas > 48 Entonces
            mostrar_urgente();
            urgentes <- calcular_urgentes(urgentes);
        SiNo
            mostrar_nourgente();
        FinSi
		
        Escribir "desea seguir ingresando solicitudes (si/no)";
        Leer respuesta;
		
    FinMientras
	
    mostrar_resultados(soporte, mantenimiento, informacion, reclamaciones, urgentes);
	
FinAlgoritmo