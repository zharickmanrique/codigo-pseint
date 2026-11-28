Algoritmo ejercicio_4
	// Desarrolla un programa que permita ingresar el nombre y precio de 5 productos. Utiliza un ciclo Para para registrar la información y una condición para identificar cuáles productos cuestan más de $50.000 y cuáles cuestan $50.000 o menos. Al finalizar, muestra los resultados de la clasificación.
	Definir nombre, mensaje, acumuladorCaros, acumuladorBaratos Como Caracter;
	Definir precio Como Real;
	Definir i, caros, baratos Como Entero;

	acumuladorCaros<-" ";
	acumuladorBaratos<-" ";
	
	Para i<-1 Hasta 5 Con Paso 1 Hacer
		Escribir " ingresa el nombre del producto:" + ConvertirATexto(i);
		Leer nombre;
		
		Escribir " ingresa el precio del producto";
		Leer precio;
		
		Si precio > 50000 Entonces
			mensaje= "nombre:" + nombre + " " + "precio:" + ConvertirATexto(precio) + " ";
			acumuladorCaros= acumuladorCaros + mensaje;
			caros<-caros + 1;
		SiNo
			mensaje= "nombre:" + nombre + " " + "precio:" + ConvertirATexto(precio) + " ";
			acumuladorBaratos= acumuladorBaratos + mensaje;
			baratos<-baratos + 1;
		Fin Si
	Fin Para
	Escribir "Productos que cuestan mas de $50.000:";
	Escribir acumuladorCaros;
	Escribir "cantidad:" + ConvertirATexto(caros);
	
	Escribir "Productos que cuestan $50.000 o menos:";
	Escribir acumuladorBaratos;
	Escribir "cantidad:" + ConvertirATexto(baratos);

FinAlgoritmo
