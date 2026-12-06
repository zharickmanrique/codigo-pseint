// Crea un programa que simule una atracción mecánica que solo puede funcionar cuando se completa un mínimo de 5 pasajeros. El programa deberá solicitar la cantidad de pasajeros que ingresan en cada turno y verificar si ya se puede iniciar la atracción. Si todavía no se alcanza el mínimo, deberá continuar solicitando pasajeros. Al finalizar, muestra un mensaje indicando que la atracción está lista.

Funcion pasajeros <- ingresar_pasajeros
	Definir pasajeros Como Entero;
	Escribir " ingrese la cantidad de pasajeros";
	Leer pasajeros;
Fin Funcion

Funcion totalpasajeros <- calcular_totalpasajeros(totalpasajeros, pasajeros)
	totalpasajeros <- totalpasajeros + pasajeros;
FinFuncion

Funcion validar_totalpasajeros(totalpasajeros)
	Si totalpasajeros < 5  Entonces
		Escribir " no se alcanza el minimo de pasajeros";
	SiNo
		Escribir " se alcanzo el minimo de pasajeros";
	Fin Si
FinFuncion

Funcion mostrar_resultados(totalpasajeros)
	Escribir " la atraccion esta lista para iniciar";
	Escribir " total de pasajeros:" + ConvertirATexto(totalpasajeros);
FinFuncion

Algoritmo atraccion_mecanica
	Repetir
		pasajeros <- ingresar_pasajeros();
		totalpasajeros <- calcular_totalpasajeros(totalpasajeros, pasajeros);
		validar_totalpasajeros(totalpasajeros);
	Hasta Que totalpasajeros >= 5
	mostrar_resultados(totalpasajeros);
FinAlgoritmo
