// Escribe un programa que permita al usuario ingresar 10 números enteros positivos. Utiliza un bucle Para para sumar todos los números ingresados. Al finalizar, muestra la suma total y valida que los números sean positivos.

Funcion num <- ingresar_num(i)
	Definir num Como Entero;
	Escribir " ingresa el numero positivo:" + ConvertirATexto(i);
	Leer num;
Fin Funcion

Funcion sumanum <- calcular_sumanum(sumanum, num)
	sumanum <- sumanum + num;
FinFuncion

Funcion mostrar_error
	Escribir " error, debe ingresar un numero positivo";
FinFuncion

Funcion mostrar_sumanum(sumanum)
	Escribir " la suma total es: " + ConvertirATexto(sumanum);
FinFuncion

Algoritmo numeros_positivos
	Definir i Como Entero
	Para i<-1 Hasta 10 Con Paso 1 Hacer
		num <- ingresar_num(i);
		
		Si num > 0 Entonces
			sumanum <- calcular_sumanum(sumanum, num);
		SiNo
			mostrar_error();
			num <- ingresar_num(i);
		Fin Si
		
	Fin Para
	mostrar_sumanum(sumanum);
	
FinAlgoritmo
