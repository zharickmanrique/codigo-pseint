// Una empresa de servicios públicos necesita calcular el valor de una factura según el servicio utilizado. El usuario podrá seleccionar entre agua, energía eléctrica o gas. Después, deberá ingresar la cantidad de unidades consumidas. Según el servicio seleccionado, el programa deberá multiplicar el consumo por la tarifa correspondiente y mostrar el valor total de la factura.

Funcion servicio <- seleccionar_servicio
	Definir servicio Como Caracter;
	Escribir "seleccione el servicio (A= agua, E= energia electrica, G= gas)";
	Leer servicio;
Fin Funcion

Funcion consumo <- ingresar_consumo
	Definir consumo Como Entero;
	Escribir "ingrese las unidades de agua consumidas:";
	Leer consumo;
FinFuncion

Funcion calcular_factura(servicio, tarifa, valortotal, consumo)
	Segun servicio Hacer
		caso "A":
			tarifa <- 5000
            valortotal <- consumo * tarifa;
            Escribir "la tarifa es de: " + ConvertirATexto(tarifa);
            Escribir "el valor total de la factura es: " + ConvertirATexto(valortotal);
		Caso "E":
			tarifa <- 6000
            valortotal <- consumo * tarifa;
            Escribir "la tarifa es de: " + ConvertirATexto(tarifa);
            Escribir "el valor total de la factura es: " + ConvertirATexto(valortotal);
		Caso "G":
			tarifa <- 3000;
            valortotal <- consumo * tarifa;
            Escribir "la tarifa es de: " + ConvertirATexto(tarifa);
            Escribir "el valor total de la factura es: " + ConvertirATexto(valortotal);
		De Otro Modo:
			Escribir " servicio no valido";
	Fin Segun	
FinFuncion

Algoritmo servicios_publicos
	servicio <- seleccionar_servicio();
	consumo <- ingresar_consumo();
	calcular_factura(servicio, tarifa, valortotal, consumo)
FinAlgoritmo
