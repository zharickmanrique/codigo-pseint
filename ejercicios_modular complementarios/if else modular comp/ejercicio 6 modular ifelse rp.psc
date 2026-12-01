// un sistema de atencion al cliente debe solicitar una clasificacion de 1 a 5 y determinar si el usuario considera que el servicio fue satisfactorio, tomando 4 como clasificacion minima positiva

Funcion clasificacion <- verificar_clasificacion
	Definir clasificacion como entero
	Escribir " ingrese la clasificacion del servicio";
	Leer clasificacion
Fin Funcion

Funcion valido <- validar_clasificacion (clasificacion)
	Si clasificacion >= 4  Entonces
		valido <- Verdadero;
	SiNo
		valido <- falso;
	Fin Si
FinFuncion

Funcion mostrar_clasificacionbuena
	Escribir " el servicio fue satisfactorio";
FinFuncion

Funcion mostrar_clasificacionmala
	Escribir " el servicio no fue satisfactorio";
FinFuncion

Algoritmo servicio
	clasificacion <- verificar_clasificacion();
	valido <- validar_clasificacion (clasificacion);
	
	Si valido = Verdadero Entonces
		mostrar_clasificacionbuena();
	SiNo
		mostrar_clasificacionmala();
	Fin Si
FinAlgoritmo
