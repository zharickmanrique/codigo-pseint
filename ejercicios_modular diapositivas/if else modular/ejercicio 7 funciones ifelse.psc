Funcion piso <- ingresar_piso
	Definir piso Como Entero;
	Escribir "ingrese el piso al que quieres subir:(1-20)";
	Leer piso;
FinFuncion

Funcion temperatura <- ingresar_temperatura
	Definir temperatura Como Real;
	Escribir "ingresa la temperatura actual";
	Leer temperatura;
Fin Funcion

Funcion validar_pisotemperatura(piso, temperatura)
	Si piso >= 1 y piso <= 20 Entonces
		Si temperatura >= 30 y temperatura <= 35 Entonces
			Escribir "el ascensor se esta moviendo al piso:" + ConvertirATexto(piso);
		SiNo
			Escribir " la temperatura no es adecuada por eso no se mueve el ascensor";
		Fin Si
	SiNo
		Escribir "error:no es valido";
		Escribir "debe ingresar un piso del 1 al 20";
	Fin Si
FinFuncion

Algoritmo ascensor
	piso <- ingresar_piso();
	temperatura <- ingresar_temperatura();
	validar_pisotemperatura(piso, temperatura);
FinAlgoritmo
