// Una persona quiere conocer cuánto dinero gasta durante una salida de compras. El programa deberá solicitar el valor de cada compra y acumular los gastos. Mientras el total no supere el presupuesto de $300.000, podrá continuar registrando compras. Cuando alcance o supere el presupuesto, deberá mostrar el total gastado

Funcion compra <- ingresar_compra
	Definir compra Como Real;
	Escribir " ingresa el valor de la compra";
	Leer compra;
Fin Funcion

Funcion total <- calcular_total(total, compra)
	total <- total + compra;
FinFuncion

Funcion mostrar_resultados(total)
	Escribir " el presupuesto ha sido alcanzado";
	Escribir " el total gastado es:" + ConvertirATexto(total);
FinFuncion

Algoritmo salida_compras
	Mientras total <= 300000 Hacer
		compra <- ingresar_compra();
		total <- calcular_total(total, compra);
	Fin Mientras
	
	mostrar_resultados(total);
FinAlgoritmo
