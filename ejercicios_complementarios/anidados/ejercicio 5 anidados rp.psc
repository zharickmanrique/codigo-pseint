Algoritmo ejercicio_5
	// Crea un programa que permita registrar vuelos hasta que el usuario decida finalizar. Utiliza Mientras para mantener activo el registro y Segun para seleccionar el destino del vuelo: Bogotá, Medellín, Cali o Cartagena. Solicita la cantidad de pasajeros y utiliza condiciones para identificar si el vuelo tiene capacidad completa o si todavía tiene asientos disponibles. Al finalizar, muestra la cantidad de vuelos registrados por destino.
	Definir destino, respuesta Como Caracter;
	Definir pasajeros, bogota, medellin, cali, cartagena Como Entero; 
	
	respuesta<-"si";
	
	Mientras respuesta = "si" Hacer
		Escribir " ingrese el destino del vuelo ( B= bogota, M= medellin, C= cali, T= cartagena)";
		Leer destino;
		Segun destino Hacer
			caso "B":
				Escribir " destino seleccionado";
				bogota<-bogota + 1;
			Caso "M":
				Escribir " destino seleccionado";
				medellin<-medellin + 1;
			Caso "C":
				Escribir " destino seleccionado";
				cali<-cali + 1;
			Caso "T":
				Escribir " destino seleccionado";
				cartagena<-cartagena + 1;
			De Otro Modo:
				Escribir " destino no valido";
		Fin Segun
		
		Escribir " ingrese la cantidad de pasajeros";
		Leer pasajeros;
		
		Si pasajeros = 50 Entonces
			Escribir "el vuelo tiene capacidad completa";
		Sino
			Si pasajeros < 50 Entonces
				Escribir "el vuelo tiene asientos disponibles";
				
			FinSi
		FinSi
		Escribir " desea seguir ingresando mas vuelos (si/no)";
		Leer respuesta;
	Fin Mientras
	Escribir "cantidad de vuelos a Bogota:" + ConvertirATexto(bogota);
	Escribir "cantidad de vuelos a Medellin:" + ConvertirATexto(medellin);
	Escribir "cantidad de vuelos a Cali:" + ConvertirATexto(cali);
	Escribir "cantidad de vuelos a Cartagena:" + ConvertirATexto(cartagena);
FinAlgoritmo
