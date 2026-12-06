// Crea un programa que permita registrar el alquiler de vehículos en una empresa. Primero solicita la cantidad de alquileres que se van a realizar. Para cada alquiler, solicita el nombre del cliente, el tipo de vehículo y la cantidad de días alquilados. Al finalizar, muestra todos los alquileres registrados y el total de días de alquiler.

Funcion alquileres <- ingresar_alquileres
    Definir alquileres Como Entero;
    Escribir "ingrese la cantidad de alquileres que se van a registrar";
    Leer alquileres;
FinFuncion

Funcion cliente <- ingresar_cliente
    Definir cliente Como Caracter;
    Escribir "ingrese el nombre del cliente";
    Leer cliente;
FinFuncion

Funcion tipoveh <- ingresar_tipoveh
    Definir tipoveh Como Caracter;
    Escribir "ingrese el tipo de vehiculo";
    Leer tipoveh;
FinFuncion

Funcion dias <- ingresar_dias
    Definir dias Como Entero;
    Escribir "ingrese la cantidad de dias alquilados";
    Leer dias;
FinFuncion

Funcion mensaje <- crear_mensaje(alquileres, i, cliente, tipoveh, dias)
    Definir mensaje Como Caracter;
    mensaje <- "alquileres:" + ConvertirATexto(i) + " " + "cliente: " + cliente + " " + "tipo de vehiculo: " + tipoveh + " " + "dias: " + ConvertirATexto(dias) + " ";
FinFuncion

Funcion acumulador <- crear_acumulador(acumulador, mensaje)
    acumulador <- acumulador + mensaje;
FinFuncion

Funcion totaldias <- calcular_totaldias(totaldias, dias)
    totaldias <- totaldias + dias;
FinFuncion

Funcion mostrar_acumulador(acumulador)
    Escribir "alquileres registrados:";
	Escribir acumulador;
FinFuncion

Funcion mostrar_totaldias(totaldias)
    Escribir "total de dias alquilados: " + ConvertirATexto(totaldias);
FinFuncion

Algoritmo registro_alquileres
	Definir i Como Entero;
    mensaje <- " ";
    acumulador <- " ";
	
    alquileres <- ingresar_alquileres();
	
    Para i <- 1 Hasta alquileres Con Paso 1 Hacer
        cliente <- ingresar_cliente();
        tipoveh <- ingresar_tipoveh();
        dias <- ingresar_dias();
		
        mensaje <- crear_mensaje(mensaje, i, cliente, tipoveh, dias);
        acumulador <- crear_acumulador(acumulador, mensaje);
        totaldias <- calcular_totaldias(totaldias, dias);
    FinPara
	
    mostrar_acumulador(acumulador);
    mostrar_totaldias(totaldias);
FinAlgoritmo