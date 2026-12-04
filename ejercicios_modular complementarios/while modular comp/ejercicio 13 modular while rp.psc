// Un restaurante necesita registrar los pedidos de sus clientes. Para cada pedido, el usuario deberá ingresar el valor correspondiente y el programa deberá acumular los ingresos. Después de cada registro, se deberá preguntar si desea ingresar otro pedido. El proceso continuará mientras la respuesta sea afirmativa. Al terminar, deberá mostrar la cantidad de pedidos y el dinero recaudado.

Funcion valorpedido <- ingresar_valorpedido
	Definir valorpedido Como Real;
	Escribir " ingrese el valor del pedido";
	Leer valorpedido;
Fin Funcion

Funcion cantpedido <- calcular_cantpedido(cantpedido)
	cantpedido <- cantpedido + 1
FinFuncion

Funcion dinerorecaudado <- calcular_dinerorecaudado(dinerorecaudado, valorpedido)
	dinerorecaudado <- dinerorecaudado + valorpedido;
FinFuncion

Funcion mostrar_resultados(cantpedido, dinerorecaudado)
	Escribir " la cantidad de pedidos es:" + ConvertirATexto(cantpedido);
	Escribir "el dinero recaudado es: $" + ConvertirATexto(dinerorecaudado);
FinFuncion

Algoritmo pedidos_restaurante
	Definir respuesta Como Caracter;
	respuesta <- "si"
	Mientras respuesta = "si" Hacer
		valorpedido <- ingresar_valorpedido();
		cantpedido <- calcular_cantpedido(cantpedido);
		dinerorecaudado <- calcular_dinerorecaudado(dinerorecaudado, valorpedido);
		
		Escribir " desea seguir ingresando otro pedido (si/no)";
		Leer respuesta;
		
	Fin Mientras
	
	mostrar_resultados(cantpedido, dinerorecaudado);
	
	
FinAlgoritmo
