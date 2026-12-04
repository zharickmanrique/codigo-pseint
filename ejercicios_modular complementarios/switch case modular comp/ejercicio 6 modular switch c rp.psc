// Una entidad necesita identificar el tipo de documento de una persona. El usuario deberá seleccionar entre cédula de ciudadanía, tarjeta de identidad, cédula de extranjería y pasaporte. El programa mostrará el nombre completo del documento elegido.

Funcion tipodocumento <- selccionar_tipodocumento
	Definir tipodocumento Como Caracter;
	Escribir " ingresa el tipo de documento que tienes (CC= cedula de ciudadania, TI= tarjeta de identidad, CE= cedula de extranjeria, P= pasaporte)";
	Leer tipodocumento;
Fin Funcion

Funcion mostrar_cc
	Escribir " documento seleccionado, cedula de ciudadania";
FinFuncion

Funcion mostrar_ti
	Escribir " documento seleccionado, tarjeta de identidad";
FinFuncion

Funcion mostrar_ce
	Escribir " documento seleccionado, cedula de extranjeria";
FinFuncion

Funcion mostrar_p
	Escribir " documento seleccionado, pasaporte";
FinFuncion

Funcion mostrar_invalido
	Escribir " documento invalido";
FinFuncion

Algoritmo tipodedocumento
	tipodocumento <- selccionar_tipodocumento();
	Segun tipodocumento Hacer
		caso "CC":
			mostrar_cc();
		caso "TI":
			mostrar_ti();
		caso "CE":
			mostrar_ce();
		caso "P":
			mostrar_p();
		De Otro Modo:
			mostrar_invalido();
	Fin Segun
	

FinAlgoritmo
