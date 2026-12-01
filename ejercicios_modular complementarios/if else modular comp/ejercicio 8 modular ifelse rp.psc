// una papeleria necesita solicitar la cantidad de hojas que desea imprimir un cliente y el precio por hoja, el sistema debe calcular el costo total y clasifique la venta: si es superior a 40000 es venta mayor o sino es venta menor	

Funcion canthojas <- ingresar_canthojas
	Definir canthojas Como Entero;
	Escribir "ingresa la cantidad de hojas que desea imprimir";
	Leer canthojas;
Fin Funcion

Funcion preciohoja <- ingresar_preciohoja
	Definir preciohoja Como Real;
	Escribir " ingrese el precio de las hojas";
	Leer preciohoja;
FinFuncion

Funcion costototal <- calcular_costototal(preciohoja, canthojas)
	Definir costotal Como Real;
	costototal <- preciohoja * canthojas;
FinFuncion

Funcion mostrar_costototal(costototal)
    Escribir " el costo total de la impresion es: $" + ConvertirATexto(costototal);
FinFuncion

Funcion validar_costototal(costototal)
	Si costototal >= 40000 Entonces
		Escribir " venta mayor";
	SiNo
		Escribir "venta menor";
	Fin Si
FinFuncion

Algoritmo papeleria
	canthojas <- ingresar_canthojas();
	preciohoja <- ingresar_preciohoja();
	costototal <- calcular_costototal(preciohoja, canthojas);
	mostrar_costototal(costototal);
	validar_costototal(costototal);
	
FinAlgoritmo
