//un sistema debe solicitar la edad de una persona y determinar si cumple con la edad minima de 18 años para registrarse en una plataforma de trabajo

Funcion edad <-ingresar_edad
	Definir edad Como Entero;
	Escribir "ingresa tu edad";
	Leer edad;
Fin Funcion

Funcion valido <- validar_edad(edad)
	Si edad > 18 Entonces
		valido <- Verdadero;
	SiNo
		valido <- falso;
	Fin Si
FinFuncion

Funcion mostrar_registro
	Escribir " se puede registrar en la plataforma de trabajo";
FinFuncion

Funcion mostrar_noregistro
	Escribir "no se puede registrar, la edad minima son 18 años";
FinFuncion

Algoritmo plataforma_trabajo
	edad <-ingresar_edad();
	valido <- validar_edad(edad);
	
	Si valido = Verdadero Entonces
		mostrar_registro();
	SiNo
		mostrar_noregistro();
	Fin Si
FinAlgoritmo
