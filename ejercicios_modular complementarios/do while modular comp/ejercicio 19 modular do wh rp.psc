// Desarrolla un programa que controle el ingreso de personas a una piscina. El usuario debe ingresar la edad de cada visitante. El sistema permitirá el ingreso a personas mayores de 12 años y contará los ingresos permitidos y rechazados. El proceso terminará cuando se hayan registrado 15 visitantes. Al finalizar, muestra los resultados.

Funcion edad <- ingresar_edad(visita)
    Definir edad Como Entero;
    Escribir "ingrese la edad del visitante: " + ConvertirATexto(visita);
    Leer edad;
FinFuncion

Funcion permitidos <- calcular_permitidos(permitidos)
    permitidos <- permitidos + 1;
FinFuncion

Funcion rechazados <- calcular_rechazados(rechazados)
    rechazados <- rechazados + 1;
FinFuncion

Funcion mostrar_permitido
    Escribir "ingreso permitido";
FinFuncion

Funcion mostrar_rechazado
    Escribir "ingreso no permitido";
FinFuncion

Funcion mostrar_resultados(visita, permitidos, rechazados)
    Escribir "total de visitantes registrados: " + ConvertirATexto(visita);
    Escribir "total de visitantes permitidos: " + ConvertirATexto(permitidos);
    Escribir "total de visitantes rechazados: " + ConvertirATexto(rechazados);
FinFuncion

Algoritmo ingreso_piscina
    Repetir
        visita <- visita + 1;
        edad <- ingresar_edad(visita);
		
        Si edad > 12 Entonces
            mostrar_permitido();
            permitidos <- calcular_permitidos(permitidos);
        SiNo
            mostrar_rechazado();
            rechazados <- calcular_rechazados(rechazados);
        FinSi
		
    Hasta Que visita = 15
	
    mostrar_resultados(visita, permitidos, rechazados);
FinAlgoritmo