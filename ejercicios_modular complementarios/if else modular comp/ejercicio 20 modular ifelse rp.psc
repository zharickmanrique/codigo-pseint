//	// Un edificio de oficinas tiene un sistema de seguridad para visitantes. Si una persona presenta una identificación válida, el vigilante debe comprobar si aparece autorizada para visitar a alguien. Si está autorizada, puede registrarse y recibir acceso según las normas del edificio; si no, se debe contactar a la persona que desea visitar. Si no presenta identificación válida, no se le permite continuar con el ingreso.

Funcion identificacion <- verificar_identificacion
	Definir identificacion Como Caracter;
	Escribir " ¿presenta una identificacion valida? (si/no)";
	Leer identificacion;
Fin Funcion

Funcion autorizacion <- verificar_autorizacion
	Definir autorizacion Como Caracter;
	Escribir " aparece autorizada para visitar a alguien (si /no)";
	Leer autorizacion;
FinFuncion

Funcion mostrar_siautorizacion
	Escribir " puede registrarse, recibes acceso segun las normas del edificio";
FinFuncion

Funcion mostrar_noautorizacion
	Escribir " debe contactar a la persona que desea visitar";
FinFuncion

Funcion mostrar_noidentificacion
	Escribir " no se le permite continuar con el ingreso";
FinFuncion

Algoritmo sistema_seguridad
	identificacion <- verificar_identificacion();
	Si identificacion = "si" Entonces
		autorizacion <- verificar_autorizacion();
		Si autorizacion = "si" Entonces
			mostrar_siautorizacion();
		SiNo
			mostrar_noautorizacion();
		Fin Si
		
	SiNo
		mostrar_noidentificacion();
	Fin Si
	
	

	
FinAlgoritmo
