//Un profesor necesita una calculadora que permita realizar una operación matemática entre dos números ingresados por el usuario. El programa debe permitir elegir entre suma, resta, multiplicación y división. Según la operación seleccionada, deberá mostrar el resultado.

Funcion operacion <- elegir_operacion
	Definir operacion Como Caracter;
	Escribir " elige que operacion matematica deseas utilizar ( S= suma, R= resta, M= multiplicacion, D= division)";
	Leer operacion;
Fin Funcion

Funcion num1 <- ingresar_num1
	Definir num1 Como Real;
	Escribir " ingresa un numero";
	Leer num1;
FinFuncion

Funcion num2 <- ingresar_num2
	Definir num2 Como Real;
	Escribir " ingresa un numero";
	Leer num2;
FinFuncion

Funcion calcular_operaciones(operacion, num1, num2)
	Definir suma, resta, multiplicacion, division Como Real;
	Segun operacion Hacer
		caso "S":
			suma <- num1 + num2;
			Escribir " el resultado de la suma de los numeros es: " + ConvertirATexto(suma);
		Caso "R":
			resta <- num1 - num2;
			Escribir " el resultado de la resta de los numeros es: " + ConvertirATexto(resta);
		Caso "M":
			multiplicacion <- num1 * num2;
			Escribir " el resultado de la multiplicacion de los numeros es: " + ConvertirATexto(multiplicacion);
		caso "D":
			division <- num1 / num2;
			Escribir " el resultado de la division de los numeros es:" + ConvertirATexto(division);
			
		De Otro Modo:
			Escribir " operacion invalida";
	Fin Segun
FinFuncion

Algoritmo calculadora
	operacion <- elegir_operacion();
	num1 <- ingresar_num1();
	num2 <- ingresar_num2();
	calcular_operaciones(operacion, num1, num2);
	
FinAlgoritmo
