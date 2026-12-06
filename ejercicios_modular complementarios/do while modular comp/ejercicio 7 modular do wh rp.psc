// Crea un programa que simule el proceso de carga de un celular. La batería inicia en 0 % y aumenta 10 % en cada ciclo. El programa debe mostrar el porcentaje actualizado después de cada incremento y terminar cuando la batería alcance el 100 %.

Funcion mostrar_porcentaje
	Escribir " la bateria esta en: 0%";
Fin Funcion

Funcion bateria <- calcular_bateria(bateria)
	bateria <- bateria + 10;
FinFuncion

Funcion mostrar_bateria(bateria)
	Escribir " la bateria esta en:" + ConvertirATexto(bateria) + " % ";
FinFuncion

Funcion mostrar_mensaje
	Escribir " el celular esta completamente cargado";
FinFuncion

Algoritmo carga_celular
	Definir bateria Como entero
	bateria <- 0;
	mostrar_porcentaje();
	Repetir
		bateria <- calcular_bateria(bateria);
		mostrar_bateria(bateria);
	Hasta Que bateria = 100
	mostrar_mensaje();
FinAlgoritmo
