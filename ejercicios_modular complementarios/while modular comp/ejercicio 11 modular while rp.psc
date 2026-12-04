// Una fábrica necesita controlar la cantidad de unidades que produce un trabajador durante su jornada. El usuario deberá ingresar las unidades fabricadas en cada registro. Mientras la producción acumulada sea inferior a 500 unidades, el programa deberá permitir nuevos registros. Al alcanzar la meta, deberá mostrar la producción total y determinar si se cumplió el objetivo establecido.

Funcion cantunidades <- ingresar_cantunidades
	Definir cantunidades Como Entero;
	Escribir " ingrese la cantidad de unidades fabricadas";
	Leer cantunidades;
Fin Funcion

Funcion total <- calcular_total(total, cantunidades)
	total <- total + cantunidades;
FinFuncion

Funcion mostrar_total(total)
	Escribir " la produccion total es:" + ConvertirATexto(total);
FinFuncion

Funcion validar_total(total)
	Si total >= 500 Entonces
		Escribir "cumplio con el objetivo establecido";
	SiNo
		Escribir "no cumplio con el objetivo establecido";
	Fin Si
FinFuncion

Algoritmo fabrica
	Mientras cantunidades < 500 Hacer
		cantunidades <- ingresar_cantunidades();
		total <- calcular_total(total, cantunidades);
	Fin Mientras
	mostrar_total(total);
	validar_total(total);
FinAlgoritmo
