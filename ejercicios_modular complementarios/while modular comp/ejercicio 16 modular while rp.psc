// Una institución educativa necesita registrar los pagos de matrícula de un estudiante. El valor total de la matrícula es de $600.000. El programa deberá solicitar cada abono realizado y descontarlo del saldo pendiente. Mientras exista una cantidad por pagar, deberá permitir registrar nuevos abonos sin aceptar pagos negativos. Cuando el saldo llegue a cero, deberá informar que la matrícula está completamente pagada.

Funcion abonomatricula <- ingresar_abonomatricula
    Definir abonomatricula Como Real;
    Escribir "ingresa el abono de tu matricula";
    Leer abonomatricula;
FinFuncion

Funcion saldopendiente <- calcular_saldopendiente(saldopendiente, abonomatricula)
    saldopendiente <- saldopendiente - abonomatricula;
FinFuncion

Funcion mostrar_saldo(saldopendiente)
    Escribir "el saldo pendiente es: " + ConvertirATexto(saldopendiente);
FinFuncion

Funcion mostrar_matricula_pagada
    Escribir "la matricula esta completamente pagada";
FinFuncion

Algoritmo pagos_matricula
	valormatricula <- 600000;
	saldopendiente <- 600000;
	Mientras saldopendiente > 0 Hacer
		abonomatricula <- ingresar_abonomatricula();
		saldopendiente <- calcular_saldopendiente(saldopendiente, abonomatricula);
		mostrar_saldo(saldopendiente);
	Fin Mientras
	mostrar_matricula_pagada();
	
FinAlgoritmo
