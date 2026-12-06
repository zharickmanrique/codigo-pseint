// Crea un programa que simule una báscula para paquetes. El usuario debe ingresar el peso de cada paquete y el programa debe acumular el peso total. El registro continuará hasta que el usuario ingrese un peso igual a cero. Al finalizar, muestra la cantidad de paquetes y el peso acumulado.

Funcion peso <- ingresar_peso
	Definir peso Como Real;
	Escribir " ingrese el peso del paquete (0 para finalizar)";
	Leer peso;
Fin Funcion

Funcion pesototal <- calcular_pesototal(pesototal, peso)
	pesototal <- pesototal + peso;
FinFuncion

Funcion cantidad <- calcular_cantidad(cantidad)
	cantidad <- cantidad + 1;
FinFuncion

Funcion mostrar_registro
	Escribir " registro finalizado";
FinFuncion

Funcion mostrar_resultados(cantidad, pesototal)
	Escribir " cantidad de paquetes registrados: " + ConvertirATexto(cantidad);
	Escribir " el peso total acumulado es: " + ConvertirATexto(pesototal);
FinFuncion

Algoritmo bascula_paquetes
	Repetir
		peso <- ingresar_peso();
		Si peso <> 0 Entonces
			pesototal <- calcular_pesototal(pesototal, peso);
			cantidad <- calcular_cantidad(cantidad);
		SiNo
			mostrar_registro();
		Fin Si
	Hasta Que peso = 0
	mostrar_resultados(cantidad, pesototal);
	
FinAlgoritmo
