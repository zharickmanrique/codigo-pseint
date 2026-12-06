// Crea un programa que simule la revisión de botellas en una fábrica. El usuario debe ingresar la capacidad de cada botella en mililitros. El sistema debe verificar si cumple con una capacidad de 500 ml. El registro continuará hasta que se hayan revisado 10 botellas. Al finalizar, muestra cuántas fueron aceptadas y cuántas rechazadas.

Funcion capacidad <- ingresar_capacidad
    Definir capacidad Como Entero;
    Escribir "ingrese la capacidad de la botella en mililitros";
    Leer capacidad;
FinFuncion

Funcion aceptadas <- calcular_aceptadas(aceptadas)
    aceptadas <- aceptadas + 1;
FinFuncion

Funcion rechazadas <- calcular_rechazadas(rechazadas)
    rechazadas <- rechazadas + 1;
FinFuncion

Funcion mostrar_aceptada
    Escribir "botella aceptada";
FinFuncion

Funcion mostrar_rechazada
    Escribir "botella rechazada";
FinFuncion

Funcion mostrar_resultados(aceptadas, rechazadas)
    Escribir "cantidad de botellas aceptadas: " + ConvertirATexto(aceptadas);
    Escribir "cantidad de botellas rechazadas: " + ConvertirATexto(rechazadas);
FinFuncion

Algoritmo revision_botellas
   
    Repetir
        capacidad <- ingresar_capacidad();
		
        Si capacidad = 500 Entonces
            mostrar_aceptada();
			aceptadas <- calcular_aceptadas(aceptadas);
        SiNo
            mostrar_rechazada();
			rechazadas <- calcular_rechazadas(rechazadas);
        FinSi
		
        revisadas <- revisadas + 1;
		
    Hasta Que revisadas = 10
	
    mostrar_resultados(aceptadas, rechazadas);
FinAlgoritmo