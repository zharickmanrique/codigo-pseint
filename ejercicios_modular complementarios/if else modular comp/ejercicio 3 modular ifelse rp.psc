// una instititucion educativa debe verificar si un estudiante completo todas las actividades de un curso para determinar si puede recibir su certificado o si debe finalizar las actividades pendientes

Funcion actividad <- verificar_actividad
	Definir actividad Como Caracter;
	Escribir " el estudiante completo todas sus actividades: (si/no)";
	Leer actividad;
Fin Funcion

Funcion valido <- validar_actividad(actividad)
	Si actividad = "si" Entonces
		valido <- Verdadero;
	SiNo
		valido <- falso;
	Fin Si
FinFuncion

Funcion mostrar_cursofinalizado
	Escribir " puede recibir el certificado";
FinFuncion

Funcion mostrar_cursoincompleto
	Escribir " debe finalizar las tareas pendientes";
FinFuncion

Algoritmo curso
	actividad <- verificar_actividad();
	valido <- validar_actividad(actividad);
	
	Si valido = Verdadero Entonces
		mostrar_cursofinalizado();
	SiNo
		mostrar_cursoincompleto();
	Fin Si
	
FinAlgoritmo
