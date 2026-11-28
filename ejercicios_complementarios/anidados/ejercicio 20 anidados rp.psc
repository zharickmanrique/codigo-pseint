Algoritmo ejercicio_20
	// Crea un programa que permita registrar 5 pedidos mediante un ciclo Para. Para cada pedido, solicita su valor y utiliza Si/Sino para determinar si supera los $50.000. Si lo supera, muestra un mensaje de pedido grande; de lo contrario, muestra pedido pequeño. Al finalizar, muestra cuántos pedidos fueron grandes y pequeños.
	Definir costo, grandes, pequeños, i Como Entero;
	
	Para i<-1 Hasta 5 Con Paso 1 Hacer
        Escribir "ingrese el valor del pedido";
        Leer costo;
		
        Si costo > 50000 Entonces
            Escribir "pedido grande";
            grandes<-grandes + 1;
        Sino
            Escribir "pedido pequeño";
            pequeños<-pequeños + 1;
        FinSi
    FinPara
	
    Escribir "RESULTADOS FINALES";
    Escribir "pedidos grandes:" + ConvertirATexto(grandes);
    Escribir "pedidos pequeños:" + ConvertirATexto(pequeños);
FinAlgoritmo
