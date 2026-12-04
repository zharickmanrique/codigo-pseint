// Una persona desea ahorrar dinero para comprar un celular que cuesta $1.500.000. El programa deberá solicitar el valor de cada aporte que realice la persona y acumular el dinero ahorrado. Mientras el ahorro sea inferior al precio del celular, deberá continuar registrando aportes. Al alcanzar o superar la meta, deberá mostrar el total ahorrado	

Funcion valoraporte <- ingresar_valoraporte
	Definir valoraporte Como Real;
	Escribir "ingrese el valor del aporte que desea ahorrar";
	Leer valoraporte;
Fin Funcion

Funcion totalahorrado <- calcular_totalahorrado(totalahorrado, valoraporte)
	totalahorrado <- totalahorrado + valoraporte;
FinFuncion

Funcion mostrar_totalahorrado(totalahorrado)
	Escribir "META ALCANZADA";
	Escribir " el total ahorrado es de:" + ConvertirATexto(totalahorrado);
FinFuncion

Algoritmo ahorro
	Mientras totalahorrado < 1500000 Hacer
		valoraporte <- ingresar_valoraporte();
		totalahorrado <- calcular_totalahorrado(totalahorrado, valoraporte);
	Fin Mientras
	mostrar_totalahorrado(totalahorrado);
FinAlgoritmo
