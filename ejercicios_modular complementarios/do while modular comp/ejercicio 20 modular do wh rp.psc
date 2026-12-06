// Crea un programa que permita registrar las donaciones recibidas por una fundación. El usuario debe ingresar el nombre del donante y el valor donado. El proceso continuará hasta que el usuario ingrese un valor de donación igual a cero. Al finalizar, muestra los nombres de los donantes, el dinero total recibido y la cantidad de donaciones.

Funcion nombre <- ingresar_nombre
	Definir nombre Como Caracter;
	Escribir " ingresa el nombre del donante";
	Leer nombre;
Fin Funcion

Funcion valordonacion <- ingresar_valordonacion
	Definir valordonacion Como Real;
	Escribir "ingresa el valor de la donacion recibida";
	Leer valordonacion;
FinFuncion

Funcion cantidad <- calcular_cantidad(cantidad)
	cantidad <- cantidad + 1;
FinFuncion

Funcion mensaje <- crear_mensaje(nombre)
	Definir mensaje Como Caracter;
	mensaje= "nombre:" + nombre + " ";
FinFuncion 

Funcion acumulador <- crear_acumulador(acumulador, mensaje)
	acumulador = acumulador + mensaje;
FinFuncion

Funcion totalrecibido <- calcular_totalrecibido(totalrecibido, valordonacion)
	totalrecibido <- totalrecibido + valordonacion;
FinFuncion

Funcion mostrar_acumulador(acumulador)
	Escribir "lista de nombres:";
	Escribir acumulador;
FinFuncion

Funcion mostrar_resultados(totalrecibido, cantidad)
	Escribir " el dinero total recibido:" + ConvertirATexto(totalrecibido);
	Escribir " cantidad de donaciones:" + ConvertirATexto(cantidad);
FinFuncion

Algoritmo registro_donaciones
	Repetir
		nombre <- ingresar_nombre();
		valordonacion <- ingresar_valordonacion();
		
		cantidad <- calcular_cantidad(cantidad);
		mensaje <- crear_mensaje(nombre);
		acumulador <- crear_acumulador(acumulador, mensaje);
		totalrecibido <- calcular_totalrecibido(totalrecibido, valordonacion);
		
	Hasta Que valordonacion= 0
	mostrar_acumulador(acumulador);
	mostrar_resultados(totalrecibido, cantidad);
FinAlgoritmo
