// Crea un programa que permita registrar el peso de 10 paquetes. Utiliza un ciclo Para para solicitar el peso de cada paquete y una condición Si/Sino para determinar si puede ser enviado. Los paquetes con un peso de hasta 20 kg serán aceptados y los que superen ese peso serán rechazados. Al finalizar, muestra la cantidad de paquetes aceptados y rechazados.

Funcion peso <- ingresar_peso(i)
	Definir peso Como Real;
	Escribir "ingresa el peso del paquete:" + ConvertirATexto(i);
	Leer peso;
Fin Funcion

Funcion mostrar_aceptado
	Escribir " paquete aceptado, puede ser enviado";
FinFuncion

Funcion aceptados <- calcular_aceptados(aceptados)
	aceptados <- aceptados + 1;
FinFuncion

Funcion mostrar_rechazado
	Escribir " paquete rechazado, no puede ser enviado";
FinFuncion

Funcion rechazados <- calcular_rechazados(rechazados)
	rechazados <- rechazados + 1;
FinFuncion

Funcion mostrar_resultados(aceptados, rechazados)
	Escribir " cantidad de paquetes aceptados:" + ConvertirATexto(aceptados);
	Escribir " cantidad de paquetes rechazados:" + ConvertirATexto(rechazados);
FinFuncion

Algoritmo paquetes
	Definir i Como Entero
	Para i<-1 Hasta 10 Con Paso 1 Hacer
		peso <- ingresar_peso(i);
		
		Si peso <= 20 Entonces
			mostrar_aceptado();
			aceptados <- calcular_aceptados(aceptados);
		SiNo
			mostrar_rechazado();
			rechazados <- calcular_rechazados(rechazados);
		Fin Si
	Fin Para
	mostrar_resultados(aceptados, rechazados);
FinAlgoritmo
