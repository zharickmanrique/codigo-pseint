Funcion plato <- seleccionar_plato
	Definir plato Como Caracter;
	Escribir "selecciona el plato que deseas elegir (A=arroz chino, J=ajiaco, P=arroz paisa)";
	Leer plato;
Fin Funcion

Funcion precioplato <- calcular_precioplato(plato)
	Definir precioplato Como Real;
	Segun plato Hacer
		caso "A":
			precioplato <- 25000;
		caso "J":
			precioplato <- 20000;
		caso "P":
			precioplato <- 15000;
		De Otro Modo:
			Escribir " plato no valido";
	Fin Segun
FinFuncion

Funcion bebida <- seleccionar_bebida
	Definir bebida Como Caracter;
	Escribir "selecciona la bebida que deseas elegir (G=gaseosa, J=jugo, L=limonada)";
	Leer bebida
FinFuncion

Funcion preciobebida <- calcular_preciobebida(bebida)
	Definir preciobebida Como Real;
	Segun bebida Hacer
		caso "G":
			preciobebida <- 5000;
		caso "J":
			preciobebida <- 3000;
		caso "L":
			preciobebida <- 4000;
		De Otro Modo:
			Escribir " bebida no valida";
	Fin Segun	
FinFuncion

Funcion totalcomida <- calcular_totalcomida(precioplato, preciobebida)
	Definir totalcomida Como Real;
	totalcomida <- precioplato + preciobebida;
FinFuncion

Funcion metodopago <- seleccionar_metodopago
	Definir metodopago Como entero;
	Escribir "seleccione el metodo de pago (1=efectivo, 2=tarjeta, 3=cheque)";
	Leer metodopago
FinFuncion

Funcion pago <- calcular_pago(totalcomida, metodopago)
	Definir descuento Como Real;
	Definir pago Como Real;
	Segun metodopago Hacer
		caso 1:
			descuento <- totalcomida * 0.05;
			pago <- totalcomida - descuento;
			Escribir " descuento aplicado:" + ConvertirATexto(descuento);
		caso 2:
			descuento <- 0;
			pago <- totalcomida;
			Escribir " no se aplica descuento";
		caso 3:
			descuento <- totalcomida * 0.10;
			pago <- totalcomida - descuento;
			Escribir " descuento aplicado:" + ConvertirATexto(descuento);
		caso 4:
			
		De Otro Modo:
			Escribir " forma de pago no valida";
	Fin Segun
FinFuncion

Funcion mostrar_total(pago)
	Escribir " total a pagar: $" + ConvertirATexto(pago);
FinFuncion

Algoritmo restaurante
	plato <- seleccionar_plato();
	precioplato <- calcular_precioplato(plato);
	bebida <- seleccionar_bebida();
	preciobebida <- calcular_preciobebida(bebida);
	totalcomida <- calcular_totalcomida(precioplato, preciobebida);
	metodopago <- seleccionar_metodopago();
	pago <- calcular_pago(totalcomida, metodopago);
	mostrar_total(pago);
FinAlgoritmo
