// Desarrolla un programa que registre el valor de compra de 10 clientes. Si una compra supera los $200.000, se aplicará un descuento del 10 %. Al finalizar, deberá mostrar el valor que debe pagar cada cliente.

Funcion valorcompra <- ingresar_compra(i)
    Definir valorcompra Como Real;
    Escribir "ingrese el valor de la compra: " + ConvertirATexto(i);
    Leer valorcompra;
FinFuncion

Funcion valorpagar <- calcular_descuento(valorcompra)
    Definir valorpagar Como Real;
    valorpagar <- valorcompra - (valorcompra * 0.10);
FinFuncion

Funcion mostrar_pago(i, valorpagar)
    Escribir "cliente ", i, ": $", valorpagar;
FinFuncion

Algoritmo compras_clientes
    Definir i Como Entero;
	
    Dimension pago[10]
	
    Para i <- 1 Hasta 10 Con Paso 1 Hacer
        valorcompra <- ingresar_compra(i);
		
        Si valorcompra > 200000 Entonces
            pago[i] <- calcular_descuento(valorcompra);
        SiNo
            pago[i] <- valorcompra;
        FinSi
    FinPara
	
    Escribir "el valor a pagar por cada cliente es:";
	
    Para i <- 1 Hasta 10 Con Paso 1 Hacer
        mostrar_pago(i, pago[i]);
    FinPara
	
FinAlgoritmo