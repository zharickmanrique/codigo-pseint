// Crea un programa que solicite un código de acceso para ingresar a una zona restringida. Utiliza Repetir/Hasta Que para permitir varios intentos hasta que el usuario ingrese el código correcto o alcance un máximo de 4 intentos. Utiliza Si/Sino para mostrar si el acceso fue permitido o denegado. Al finalizar, informa el resultado del proceso.

Funcion codigo <- ingresar_codigo
	Definir codigo Como caracter;
	Escribir "ingrese el codigo de acceso";
	Leer codigo;
Fin Funcion

Funcion validar_codigo(codigo)
	Si codigo = "1234" Entonces
		Escribir "codigo correcto";
	Sino
		Escribir "codigo incorrecto";
	FinSi
FinFuncion

Funcion intentos <- calcular_intentos(intentos)
	intentos <- intentos + 1;
FinFuncion

Funcion validar_acceso(codigo)
	Si codigo = "1234" Entonces
		Escribir "acceso permitido";
	Sino
		Escribir "acceso denegado";
	FinSi
FinFuncion

Funcion mostrar_intentos(intentos)
	Escribir "cantidad de intentos realizados:" + ConvertirATexto(intentos);
FinFuncion

Algoritmo ingreso_zona
	Repetir
		codigo <- ingresar_codigo();
		validar_codigo(codigo);
		
		intentos <- calcular_intentos(intentos);
		
	Hasta Que codigo = "1234" O intentos = 4
	
	validar_acceso(codigo);
	mostrar_intentos(intentos);
	
FinAlgoritmo
