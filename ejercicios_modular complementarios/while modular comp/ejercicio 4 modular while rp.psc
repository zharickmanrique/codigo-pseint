// Una fábrica necesita supervisar la temperatura de una máquina durante su funcionamiento. El usuario deberá ingresar las temperaturas registradas. Mientras la temperatura se mantenga por debajo de los 80 grados, el programa permitirá continuar con el monitoreo. Si alcanza o supera ese límite, deberá mostrar una alerta y finalizar el registro.

Funcion temperatura <- ingresar_temperatura
	Definir temperatura Como Real;
	Escribir " ingrese la temperatura de la fabrica";
	Leer temperatura;
Fin Funcion

Funcion temperaturanueva <- mostrar_temperaturapordebajo(temperatura)
	Definir temperaturanueva Como Real;
	Escribir "continue ingresando la temperatura";
	Leer temperaturanueva;
FinFuncion

Funcion mostrar_alerta
	Escribir "ALERTA, registro finalizado";
FinFuncion

Algoritmo fabrica
	temperatura <- ingresar_temperatura();
	Mientras temperatura < 80  Hacer;
		temperatura <- mostrar_temperaturapordebajo(temperatura);
	Fin Mientras
	mostrar_alerta();
FinAlgoritmo
