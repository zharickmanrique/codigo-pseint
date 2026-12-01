//una empresa debe registrar las horas trabajadas por un empleado durante la semana y determinar si trabajo mas de las 48 horas semanales, si es asi debe recibir pago de horas extras de lo contrario recibiria el pago normal

Funcion horas <- ingresar_horas
	Definir horas como entero;
	Escribir "ingresa la cantidad de horas trabajadas";
	Leer horas;
Fin Funcion

Funcion valido <- validar_horas(horas)
	Si horas >= 48 Entonces
		valido <- Verdadero;
	SiNo
		valido <- falso;
	Fin Si
FinFuncion

Funcion mostrar_pagoconhorasextras
    Escribir "debe recibir pago de horas extras";
FinFuncion

Funcion mostrar_pagosinhorasextras
	Escribir " debe recibir pago normal";
FinFuncion

Algoritmo horas_trabajadas
	horas <- ingresar_horas();
	valido <- validar_horas(horas);
	
	Si valido = Verdadero Entonces
		mostrar_pagoconhorasextras();
	SiNo
		mostrar_pagosinhorasextras();
	Fin Si
	
FinAlgoritmo
