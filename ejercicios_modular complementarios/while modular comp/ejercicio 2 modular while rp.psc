// Una plataforma educativa necesita verificar el acceso de sus estudiantes mediante una contraseña. El usuario deberá ingresar la contraseña y, mientras no sea correcta, el programa deberá solicitarla nuevamente. Cuando se introduzca la contraseña correcta, se permitirá el acceso al sistema.

Funcion contraseña <- ingresar_contraseña
	Definir contraseña como caracter
	Escribir " ingrese la contraseña";
	Leer contraseña;
Fin Funcion

Funcion mostrar_contraseñaincorrecta(contraseña)
	Escribir " contraseña incorrecta, intente de nuevo";
	Leer contraseña;
FinFuncion

Funcion mostrar_contraseñacorrecta
	Escribir " contraseña correcta, acceso permitido";
FinFuncion

Algoritmo plataforma_educativa
	contraseña <- ingresar_contraseña();
	Mientras contraseña <> "12345" Hacer
		
		mostrar_contraseñaincorrecta(contraseña)
		
	Fin Mientras
	mostrar_contraseñacorrecta();
	
FinAlgoritmo
