// Crea un programa que simule una agenda de citas médicas. El usuario deberá ingresar la cantidad de citas que desea registrar. Mediante un bucle, solicita el nombre del paciente, su documento y la hora de la cita. Al finalizar, muestra la lista de pacientes con sus respectivas citas.

Funcion cantcitas <- ingresar_cantcitas
	Definir cantcitas Como Entero;
	Escribir " ingrese la cantidad de citas que desea registrar";
	Leer cantcitas;
Fin Funcion

Funcion nombre <- ingresar_nombre
	Definir nombre Como Caracter;
	Escribir " ingresa el nombre del paciente";
	Leer nombre;
FinFuncion

Funcion documento <- ingresar_documento
	Definir documento como entero;
	Escribir " ingresa el documento del paciente";
	Leer documento;
FinFuncion

Funcion hora <- ingresar_hora
	Definir hora Como Caracter;
	Escribir " ingresa la hora de la cita";
	Leer hora;
FinFuncion

Funcion mensaje <- crear_mensaje(i, cantcitas, nombre, documento, hora )
	Definir mensaje Como Caracter;
	mensaje= "cantcitas:" + ConvertirATexto(i) +" nombre:" + nombre + " " + " documento:" + ConvertirATexto(documento) + " " + "hora:" + hora + " " ;
FinFuncion

Funcion acumulador <- crear_acumulador(acumulador, mensaje)
	acumulador = acumulador + mensaje;
FinFuncion

Funcion mostrar_acumulador(acumulador)
	Escribir " lista de pacientes con sus citas:"
	Escribir acumulador;
FinFuncion

Algoritmo agenda_citas
	Definir i Como Entero
	mensaje<-" ";
	acumulador<-" ";
	cantcitas <- ingresar_cantcitas();
	
	Para i<-1 Hasta cantcitas Con Paso 1 Hacer
		nombre <- ingresar_nombre();
		documento <- ingresar_documento();
		
		hora <- ingresar_hora();
		mensaje <- crear_mensaje(i, cantcitas, nombre, documento, hora )
		acumulador <- crear_acumulador(acumulador, mensaje);
	Fin Para
	mostrar_acumulador(acumulador);
FinAlgoritmo
