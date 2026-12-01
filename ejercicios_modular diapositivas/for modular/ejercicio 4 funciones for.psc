Funcion cantnum <- ingresar_cantnum
	Definir cantnum Como Entero;
	Escribir " cuantos numeros desea ingresar";
	Leer cantnum;	
Fin Funcion

Funcion num <- ingresar_num
	Definir num Como Entero;
	Escribir "ingresa un numero entero";
	Leer num;
FinFuncion

Funcion suma <- calcular_suma(suma, num)
	suma <- suma + num;
FinFuncion

Funcion mostrar_suma(suma)
	Escribir " la suma total de los numeros ingresados es: " + ConvertirATexto(suma);
FinFuncion

Algoritmo lista_numeros
	Definir i Como Entero;
	cantnum <- ingresar_cantnum;
	
	Para i<-1 Hasta cantnum Con Paso 1 Hacer
		num <- ingresar_num();
		suma <- calcular_suma(suma, num);
	Fin Para
	mostrar_suma(suma);
FinAlgoritmo
