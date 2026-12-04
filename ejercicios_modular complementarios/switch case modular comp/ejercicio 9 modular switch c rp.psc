//Una empresa de transporte necesita un programa para calcular el precio de un viaje según el medio de transporte elegido. Las opciones son bus urbano, taxi, motocicleta de servicio público y bicicleta de alquiler. Según la opción seleccionada, el sistema deberá mostrar la tarifa establecida para cada servicio.

Funcion opciontransporte <- seleccionar_opciontransporte
	Definir opciontransporte Como Caracter;
	Escribir "seleccione el medio de transporte para su viaje ( BU= bus urbano, T= taxi, MSP= motocicleta de servicio publico, BA= bicicleta de alquiler)";
	Leer opciontransporte;	
Fin Funcion

Funcion mostrar_servicio1
	Escribir " el precio del servicio es de: $4000";
FinFuncion

Funcion mostrar_servicio2
	Escribir " el precio del servicio es de: $8000";
FinFuncion

Funcion mostrar_servicio3
	Escribir " el precio del servicio es de: $6000";
FinFuncion

Funcion mostrar_servicio4
	Escribir " el precio del servicio es de: $5000";
FinFuncion

Funcion mostrar_error
	Escribir " transporte invalido";
FinFuncion

Algoritmo empresa_transporte
	opciontransporte <- seleccionar_opciontransporte();
	Segun opciontransporte Hacer
		caso "BU":
			mostrar_servicio1();
		caso "T":
			mostrar_servicio2();
		caso "MSP":
			mostrar_servicio3();
		Caso "BA":
			mostrar_servicio4();
		De Otro Modo:
			mostrar_error();
	Fin Segun
	
FinAlgoritmo
