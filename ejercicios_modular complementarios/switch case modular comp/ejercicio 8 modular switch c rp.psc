// Un estudiante necesita un programa para convertir una temperatura ingresada en grados Celsius. El usuario podrá seleccionar si desea convertirla a Fahrenheit o a Kelvin. El programa deberá realizar la conversión correspondiente y mostrar el resultado.

Funcion celsius <- ingresar_celsius
	Definir celsius Como Real;
	Escribir "ingresa la temperatura en grados celsius";
	Leer celsius;
Fin Funcion

Funcion tipotemperatura <- elegir_tipotemperatura
	Definir tipotemperatura Como Caracter;
	Escribir " elige a que temperatura deseas convertir la temperatura ingresada en grados celsius (F= fahrenheit, K= kelvin)";
	Leer tipotemperatura;
FinFuncion

Funcion fahrenheit <- calcular_fahrenheit
	Definir fahrenheit Como Real;
	fahrenheit <- (celsius * 9/5) + 32;
FinFuncion

Funcion mostrar_fahrenheit(fahrenheit)
    Escribir " la temperatura en grados fahrenheit es de: " + ConvertirATexto(fahrenheit) + "grados";
FinFuncion

Funcion kelvin <- calcular_kelvin
	Definir kelvin Como Real;
	kelvin<- celsius + 273;
FinFuncion

Funcion mostrar_kelvin(kelvin)
	Escribir " la temperatura en grados kelvin es de:" + ConvertirATexto(kelvin) + "grados";
FinFuncion

Funcion mostrar_error
	Escribir " temperatura incorrecta";
FinFuncion

Algoritmo temperaturas
	tipotemperatura <- elegir_tipotemperatura();
	celsius <- ingresar_celsius();
	Segun tipotemperatura Hacer
		caso "F":
			fahrenheit <- calcular_fahrenheit();
			mostrar_fahrenheit(fahrenheit);
		caso "K":
			kelvin <- calcular_kelvin();
			mostrar_kelvin(kelvin);
		De Otro Modo:
			mostrar_error();
	Fin Segun
	
FinAlgoritmo
