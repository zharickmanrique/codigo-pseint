// Desarrolla un programa que simule el registro de envíos de una empresa de mensajería. Solicita la cantidad de paquetes que se van a enviar. Para cada paquete, solicita el nombre del destinatario, la ciudad de destino y el peso en kilogramos. Al finalizar, muestra el resumen de los paquetes enviados y el peso total transportado.

Funcion cantpaquetes <- ingresar_cantpaquetes
	Definir cantpaquetes Como Entero;
	Escribir " ingresa la cantidad de paquetes que vas a enviar" ;
	Leer cantpaquetes;
Fin Funcion

Funcion destinario <- ingresar_destinario
	Definir destinario Como Caracter;
	Escribir " ingresa el nombre del destinario";
	Leer destinario
FinFuncion

Funcion ciudad <- ingresar_ciudad
	Definir ciudad Como Caracter;
	Escribir " ingresa la ciudad de destino";
	Leer ciudad;
FinFuncion

Funcion peso <- ingresar_peso
	Definir peso Como Real;
	Escribir " ingresa el peso del paquete";
	Leer peso ;
FinFuncion

Funcion pesototal <- calcular_pesototal(pesototal, peso)
	pesototal <- pesototal + peso;
FinFuncion

Funcion mensaje <- crear_mensaje(i, cantpaquetes, destinario, ciudad, peso )
	Definir mensaje Como Caracter;
	mensaje= "cantpaquetes:" + ConvertirATexto(i) +" destinario:" + destinario + " " + " ciudad:" + ciudad + " " + "peso:" + ConvertirATexto(peso) + " kg" + " ";
FinFuncion

Funcion acumulador <- crear_acumulador(acumulador, mensaje)
	acumulador = acumulador + mensaje;
FinFuncion

Funcion mostrar_acumulador(acumulador)
	Escribir " resumen de paquetes enviados:"
	Escribir acumulador;
FinFuncion

Funcion mostrar_pesototal(pesototal)
	Escribir " peso total transportado:" + ConvertirATexto(pesototal) + " kg";
FinFuncion


Algoritmo registro_envios
	Definir i Como Entero
	mensaje<-" ";
	acumulador<-" ";
	
	cantpaquetes <- ingresar_cantpaquetes
	Para i<-1 Hasta cantpaquetes Con Paso 1 Hacer
		destinario <- ingresar_destinario();
		ciudad <- ingresar_ciudad();
		peso <- ingresar_peso();
		pesototal <- calcular_pesototal(pesototal, peso);
		
		mensaje <- crear_mensaje(i, cantpaquetes, destinario, ciudad, peso );
		acumulador <- crear_acumulador(acumulador, mensaje);
	Fin Para
	mostrar_acumulador(acumulador);
	mostrar_pesototal(pesototal);
FinAlgoritmo
