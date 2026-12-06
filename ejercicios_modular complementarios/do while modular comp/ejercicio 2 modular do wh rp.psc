// Desarrolla un programa que permita registrar los vehículos que ingresan a un parqueadero. El usuario debe ingresar la placa y el número de horas estacionadas. El programa debe calcular el costo de cada vehículo a $3.000 por hora y repetir el registro hasta que el usuario decida finalizar. Al terminar, muestra el total recaudado y la cantidad de vehículos registrados.

Funcion placa <- ingresar_placa
	Definir placa Como Caracter;
	Escribir "ingrese la placa del vehiculo:";
	Leer placa;
Fin Funcion

Funcion horas <- ingresar_horas
	Definir horas Como Entero;
	Escribir "ingrese el numero de horas estacionadas:";
	Leer horas;
FinFuncion

Funcion costo <- calcular_costo(horas)
	Definir costo Como Real;
	costo <- 3000 * horas;
FinFuncion

Funcion mostrar_resultados(placa, horas, costo)
	Escribir " la placa del vehiculo es:" + placa;
	Escribir " el numero de horas estacionadas es:" + ConvertirATexto(horas);
	Escribir " el costo del vehiculo es:" + ConvertirATexto(costo);
FinFuncion

Funcion totalrecaudado <- calcular_totalrecaudado(totalrecaudado, costo)
	totalrecaudado <- totalrecaudado + costo;
FinFuncion

Funcion mostrar_totalrecaudado(totalrecaudado)
	Escribir " el total recaudado es:" + ConvertirATexto(totalrecaudado);
FinFuncion

Funcion cantidad <- calcular_cantidad(cantidad)
	cantidad <- cantidad + 1;
FinFuncion

Funcion mostrar_cantidad(cantidad)
	Escribir " la cantidad de vehiculos es:" + ConvertirATexto(cantidad);
FinFuncion

Algoritmo parqueadero
	Definir respuesta Como Caracter
	respuesta <- "no"
	Repetir
		placa <- ingresar_placa();
        horas <- ingresar_horas();
		costo <- calcular_costo(horas);
		
		mostrar_resultados(placa, horas, costo);
		totalrecaudado <- calcular_totalrecaudado(totalrecaudado, costo);
		cantidad <- calcular_cantidad(cantidad);
		
		Escribir " desea ingresar mas vehiculos (si/no)";
		Leer respuesta;
	Hasta Que respuesta = "no"
	
	mostrar_totalrecaudado(totalrecaudado);
	mostrar_cantidad(cantidad);
FinAlgoritmo
