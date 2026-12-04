// Una máquina expendedora permite seleccionar productos mediante un código numérico. El usuario deberá ingresar el código del producto que desea comprar. Si el código no corresponde a ninguno de los productos disponibles, el programa deberá solicitarlo nuevamente. El proceso continuará hasta que se introduzca un código válido y se pueda realizar la selección.

Funcion codigo <- ingresar_codigo
	Definir codigo Como Entero;
	Escribir " ingresa el codigo del producto que desea comprar";
	Leer codigo;
FinFuncion

Funcion mostrar_productos
	Escribir "1501. chuzos";
	Escribir "1502. papas";
	Escribir "1503. empanadas";
FinFuncion

Funcion mostrar_codigoinvalido(codigo)
	Escribir " incorrecto, debes seguir ingresando el codigo";
	Leer codigo
FinFuncion

Funcion mostrar_codigovalido
	Escribir " codigo valido, puedes realizar la seleccion";
FinFuncion

Algoritmo maquina_expendedora
	mostrar_productos();
	codigo <- ingresar_codigo();
	
	Mientras codigo < 1501 o codigo > 1503 Hacer
		mostrar_codigoinvalido(codigo);
		codigo <- ingresar_codigo();
	FinMientras
	mostrar_codigovalido();
FinAlgoritmo
