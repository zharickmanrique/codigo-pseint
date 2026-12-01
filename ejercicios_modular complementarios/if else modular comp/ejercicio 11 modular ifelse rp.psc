//Un sistema debe comprobar si el estudiante tiene una cuenta registrada. Si la tiene, debe verificar si su contraseña es correcta para permitir el acceso o solicitar que la revise.

Funcion cuenta <- verificar_cuenta
	Definir cuenta Como Caracter;
	Escribir " ¿tiene una cuenta registrada? (si/no)";
	Leer cuenta;
Fin Funcion

Funcion contraseña <- ingresar_contraseña
	Definir contraseña Como Caracter;
	Escribir "ingrese su contraseña";
	Leer contraseña;
FinFuncion

Funcion validar_cuenta(cuenta)
    Escribir "tiene una cuenta registrada";
FinFuncion

Funcion verificar_contraseña(contraseña)
    Escribir "acceso permitido: contraseña correcta";
FinFuncion

Funcion mostrar_errorcontraseña
    Escribir "contraseña incorrecta, revise e intente nuevamente";
FinFuncion

Funcion mostrar_errorcuenta
    Escribir "ERROR, no tiene una cuenta registrada, registrese";
FinFuncion 

Algoritmo cuenta_registrada
	cuenta <- verificar_cuenta();
	
    Si cuenta = "si" Entonces
		validar_cuenta(cuenta);
		contraseña <- ingresar_contraseña();
		Si contraseña = "123" Entonces
			verificar_contraseña(contraseña);
		SiNo
			mostrar_errorcontraseña();
		Fin Si
	SiNo
		mostrar_errorcuenta();
	Fin Si
FinAlgoritmo
