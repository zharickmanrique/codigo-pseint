// Crea un programa que permita ingresar el nombre y el salario básico de 6 empleados. El sistema deberá calcular un aumento del 10 % para cada empleado. Al finalizar, muestra el nombre y el nuevo salario de cada uno.

Funcion nombre <- ingresar_nombre
	Definir nombre Como Caracter;
	Escribir " ingrese su nombre";
	Leer nombre;
Fin Funcion

Funcion salario <- ingresar_salario
	Definir salario Como Real;
	Escribir "ingrese el salario basico";
	Leer salario;
FinFuncion

Funcion salariofinal <- calcular_salariofinal(salario)
	salariofinal <- salario + ( salario * 0.10);
FinFuncion

Funcion mensaje <- crear_mensaje(nombre, salariofinal)
	Definir mensaje Como Caracter;
	mensaje= "nombre:" + nombre + " " + " salariofinal " + ConvertirATexto(salariofinal) + " ";
FinFuncion  

Funcion acumulador <- crear_acumulador(acumulador, mensaje)
	acumulador = acumulador + mensaje;
FinFuncion

Funcion mostrar_acumulador(acumulador)
	Escribir acumulador;
FinFuncion

Algoritmo empleados
	Definir i Como Entero;
	acumulador<-" ";
	mensaje<-" ";
	
	Para i<-1 Hasta 6 Con Paso 1 Hacer
		nombre <- ingresar_nombre();
		salario <- ingresar_salario();
		salariofinal <- calcular_salariofinal(salario);
		mensaje <- crear_mensaje(nombre, salariofinal);
		acumulador <- crear_acumulador(acumulador, mensaje);
	Fin Para
	mostrar_acumulador(acumulador);
FinAlgoritmo
