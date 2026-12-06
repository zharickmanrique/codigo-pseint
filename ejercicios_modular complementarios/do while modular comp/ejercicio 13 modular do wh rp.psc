// Crea un programa que simule el movimiento de una escalera eléctrica. El usuario debe indicar cuántos escalones avanza la escalera en cada ciclo. El programa debe acumular los escalones recorridos hasta alcanzar o superar los 100 escalones. Al finalizar, muestra el total recorrido y la cantidad de ciclos realizados.

Funcion escalones <- ingresar_escalones
	Definir escalones Como Entero;
	Escribir "ingrese cuantos escalones ha avanzado";
	Leer escalones;
Fin Funcion

Funcion total <- calcular_total(total, escalones)
	total <- total + escalones;
FinFuncion

Funcion ciclos <- calcular_ciclos(ciclos)
	ciclos <- ciclos + 1;
FinFuncion

Funcion mostrar_escalones(total)
	Escribir "escalones recorridos:" + ConvertirATexto(total);
FinFuncion

Funcion mostrar_resultados(total, ciclos)
	Escribir " el total recorrido es:" + ConvertirATexto(total);
	Escribir " la cantidad de ciclos realizados es:" + ConvertirATexto(ciclos);
FinFuncion

Algoritmo escalera_electrica
	Repetir
		escalones <- ingresar_escalones();
		total <- calcular_total(total, escalones);
		ciclos <- calcular_ciclos(ciclos);
		
		mostrar_escalones(total);
	Hasta Que total >= 100
	mostrar_resultados(total, ciclos);
	
FinAlgoritmo
