Funcion temperatura <- ingresar_temperatura
	Definir temperatura Como Real;
	Escribir "ingresa su temperatura actual";
	Leer temperatura;
Fin Funcion

Funcion resultado <- validar_temperatura(temperatura)
	Definir resultado Como Logico;
	
	Si temperatura >= 25 y temperatura <= 35 Entonces
		resultado <- verdadero;
	SiNo
		resultado <- falso;
	Fin Si
FinFuncion

Funcion mostrar_alerta
	Escribir " ALERTA, continua ingresando su temperatura";
FinFuncion

Funcion mostrar_confirmacion
	Escribir " su temperatura se encuentra en el rango aceptado";
FinFuncion

Algoritmo sensor
	Repetir
		temperatura <- ingresar_temperatura();
		resultado <- validar_temperatura(temperatura);
		Si resultado = Falso Entonces
            mostrar_alerta();
        SiNo
            mostrar_confirmacion();
        FinSi
	Hasta Que resultado= Verdadero
	
FinAlgoritmo
