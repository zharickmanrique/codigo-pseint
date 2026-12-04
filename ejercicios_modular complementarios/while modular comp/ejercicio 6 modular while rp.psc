// Una persona desea simular el consumo de batería de su celular mientras utiliza diferentes aplicaciones. El programa deberá iniciar con una batería del 100 % y disminuir un porcentaje cada vez que se utilice una aplicación. Mientras la batería sea superior al 10 %, podrá continuar utilizando el celular. Cuando llegue al 10 % o menos, deberá mostrar un mensaje indicando que es necesario conectar el cargador.

Funcion consumo <- ingresar_consumo
	Definir consumo Como Real;
	Escribir " ingresa el porcentaje de bateria consumido";
	Leer consumo;
Fin Funcion

Funcion mostrar_mensajeuso
	Escribir " puedes seguir usando el celular";
FinFuncion

Funcion bateria <- calcular_bateria(bateria, consumo)
	bateria <- bateria - consumo; 
FinFuncion

Funcion mostrar_bateria(bateria)
	Escribir " la bateria restante es:" + ConvertirATexto(bateria) + " % ";
	Escribir " necesitas conectar el cargador";
FinFuncion

Algoritmo consumo_bateria
	bateria <- 100
	Mientras bateria > 10 Hacer
		mostrar_mensajeuso();
		consumo <- ingresar_consumo();
		
		bateria <- calcular_bateria(bateria, consumo);
	Fin Mientras
	mostrar_bateria(bateria);

FinAlgoritmo
