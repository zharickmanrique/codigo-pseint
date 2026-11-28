Funcion temperatura <- ingresar_temperatura
	Definir temperatura Como Real;
	Escribir "ingresa la temperatura actual";
	Leer temperatura;
Fin Funcion

Funcion umbral <- ingresar_umbral
	Definir umbral Como Real;
	Escribir "ingrese el umbral de alerta";
	Leer umbral;
FinFuncion

Funcion valido <- validar_temperaturaumbral(temperatura, umbral)
	Si temperatura > umbral Entonces
		valido <- Falso;
	SiNo
		valido <- Verdadero;
	Fin Si
FinFuncion

Funcion mostrar_temperaturaincorrecta
	Escribir "ALERTA, temperatura por encima del umbral";
FinFuncion

Funcion mostrar_temperaturaAdecuada
	Escribir "la temperatura es normal";
FinFuncion

Algoritmo sensor
	temperatura <- ingresar_temperatura();
	umbral <- ingresar_umbral();
	valido <- validar_temperaturaumbral(temperatura, umbral);
	Si valido = falso Entonces
		mostrar_temperaturaincorrecta();
	SiNo
		mostrar_temperaturaAdecuada();
	Fin Si
	
	
FinAlgoritmo
