Funcion numer <- ingresarnumero
	Definir numer Como Entero;
	Escribir "ingrese un numero entero positivo";
	Leer numer;
FinFuncion
Funcion mensaje <- crearmensaje(numer)
	definir mensaje Como Caracter
	mensaje = "numero:" + ConvertirATexto(numer);
	
	escribir mensaje
	
FinFuncion
Funcion cronometro <- calcularcronometro(numer)
	cronometro <- numer - 1
FinFuncion

Funcion men <- salirmensaje
	definir men Como Caracter
	Escribir "tiempo cumplido";
FinFuncion

Algoritmo numerocal
	numer <- ingresarnumero
	Mientras numer >= 0 Hacer
		mensaje <- crearmensaje(numer)
		numer <- calcularcronometro(numer)
	Fin Mientras
	men <- salirmensaje
FinAlgoritmo
