// Crea un programa que permita registrar vuelos hasta que el usuario decida finalizar. Utiliza Mientras para mantener activo el registro y Segun para seleccionar el destino del vuelo: Bogotá, Medellín, Cali o Cartagena. Solicita la cantidad de pasajeros y utiliza condiciones para identificar si el vuelo tiene capacidad completa o si todavía tiene asientos disponibles. Al finalizar, muestra la cantidad de vuelos registrados por destino.

Funcion destino <- ingresar_destino
    Definir destino Como Caracter;
    Escribir "ingrese el destino del vuelo (B= bogota, M= medellin, C= cali, T= cartagena)";
    Leer destino;
FinFuncion

Funcion pasajeros <- ingresar_pasajeros
    Definir pasajeros Como Entero;
    Escribir "ingrese la cantidad de pasajeros";
    Leer pasajeros;
FinFuncion

Funcion contador <- contar_vuelos(contador)
    contador <- contador + 1;
FinFuncion

Funcion mostrar_capacidadcompleta
    Escribir "el vuelo tiene capacidad completa";
FinFuncion

Funcion mostrar_asientosdisponibles
    Escribir "el vuelo tiene asientos disponibles";
FinFuncion

Funcion mostrar_resultados(bogota, medellin, cali, cartagena)
    Escribir "cantidad de vuelos a Bogota: " + ConvertirATexto(bogota);
    Escribir "cantidad de vuelos a Medellin: " + ConvertirATexto(medellin);
    Escribir "cantidad de vuelos a Cali: " + ConvertirATexto(cali);
    Escribir "cantidad de vuelos a Cartagena: " + ConvertirATexto(cartagena);
FinFuncion

Algoritmo registro_vuelos
    Definir respuesta Como Caracter;
    respuesta <- "si";
	
    Mientras respuesta = "si" Hacer
		
        destino <- ingresar_destino();
		
        Segun destino Hacer
            Caso "B":
                Escribir "destino seleccionado";
                bogota <- contar_vuelos(bogota);
            Caso "M":
                Escribir "destino seleccionado";
                medellin <- contar_vuelos(medellin);
            Caso "C":
                Escribir "destino seleccionado";
                cali <- contar_vuelos(cali);
            Caso "T":
                Escribir "destino seleccionado";
                cartagena <- contar_vuelos(cartagena);
            De Otro Modo:
                Escribir "destino no valido";
        FinSegun
		
        pasajeros <- ingresar_pasajeros();
		
        Si pasajeros = 50 Entonces
            mostrar_capacidadcompleta();
        SiNo
            Si pasajeros < 50 Entonces
                mostrar_asientosdisponibles();
            FinSi
        FinSi
		
        Escribir "desea seguir ingresando mas vuelos (si/no)":
        Leer respuesta;
		
    FinMientras
	
    mostrar_resultados(bogota, medellin, cali, cartagena);
	
FinAlgoritmo