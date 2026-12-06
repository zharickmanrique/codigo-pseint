// Crea un programa que permita registrar 5 pedidos mediante un ciclo Para. Para cada pedido, solicita su valor y utiliza Si/Sino para determinar si supera los $50.000. Si lo supera, muestra un mensaje de pedido grande; de lo contrario, muestra pedido pequeño. Al finalizar, muestra cuántos pedidos fueron grandes y pequeños.

Funcion costo <- ingresar_costo
	Definir costo Como Real;
	Escribir "ingrese el valor del pedido";
	Leer costo;
Fin Funcion

Funcion grandes <- calcular_grandes(grandes)
	grandes <- grandes + 1;
FinFuncion

Funcion pequeños <- calcular_pequeños(pequeños)
	pequeños <- pequeños + 1;
FinFuncion

Funcion mostrar_resultados(grandes, pequeños)
	Escribir "RESULTADOS FINALES";
    Escribir "pedidos grandes:" + ConvertirATexto(grandes);
    Escribir "pedidos pequeños:" + ConvertirATexto(pequeños);
FinFuncion

Algoritmo pedidos
	Definir i Como Entero;
	Para i<-1 Hasta 5 Con Paso 1 Hacer
        costo <- ingresar_costo();
		
        Si costo > 50000 Entonces
            Escribir "pedido grande";
            grandes <- calcular_grandes(grandes);
        Sino
            Escribir "pedido pequeño";
            pequeños <- calcular_pequeños(pequeños);
        FinSi
    FinPara
	mostrar_resultados(grandes, pequeños);
	
FinAlgoritmo

