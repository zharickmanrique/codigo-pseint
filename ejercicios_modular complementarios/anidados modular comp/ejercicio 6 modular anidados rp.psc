Funcion opcion_tipo <- elegir_opciontipo
	Definir opcion_tipo Como Caracter;
	Escribir "ingrese la opcion que deseas elegir (C= crear documento, S= consultar documento, M= modificar documento, E= eliminar documento)";
	Leer opcion_tipo;
FinFuncion

Funcion mostrar_creado
    Escribir "documento creado correctamente";
FinFuncion

Funcion mostrar_consultado
    Escribir "documento consultado correctamente";
FinFuncion

Funcion mostrar_modificado
    Escribir "documento modificado correctamente";
FinFuncion

Funcion mostrar_eliminado
    Escribir "documento eliminado correctamente";
FinFuncion

Funcion mostrar_sindocumentos
    Escribir "no existen documentos disponibles";
FinFuncion

Funcion mostrar_sinmodificar
    Escribir "no existen documentos para modificar";
FinFuncion

Funcion mostrar_sineliminar
    Escribir "no existen documentos para eliminar";
FinFuncion

Funcion contador <- crear_contador(contador)
    contador <- contador + 1;
FinFuncion

Funcion disponibles <- sumar_disponibles(disponibles)
    disponibles <- disponibles + 1;
FinFuncion

Funcion disponibles <- restar_disponibles(disponibles)
    disponibles <- disponibles - 1;
FinFuncion

Funcion mostrar_resultados(creados, eliminados, disponibles)
    Escribir "Cantidad de documentos creados: " + ConvertirATexto(creados);
    Escribir "Cantidad de documentos eliminados: " + ConvertirATexto(eliminados);
    Escribir "Cantidad de documentos disponibles: " + ConvertirATexto(disponibles);
FinFuncion

Algoritmo gestion_documental
    Definir respuesta Como Caracter;
    Definir creados, eliminados, disponibles Como Entero;
    respuesta <- "si";
	
    Mientras respuesta = "si" Hacer
		
        opcion_tipo <- elegir_opciontipo();
		
        Segun opcion_tipo Hacer
            Caso "C":
                mostrar_creado();
                creados <- crear_contador(creados);
                disponibles <- sumar_disponibles(disponibles);
				
            Caso "S":
                Si disponibles > 0 Entonces
                    mostrar_consultado();
                SiNo
                    mostrar_sindocumentos();
                FinSi
				
            Caso "M":
                Si disponibles > 0 Entonces
                    mostrar_modificado();
                SiNo
                    mostrar_sinmodificar();
                FinSi
				
            Caso "E":
                Si disponibles > 0 Entonces
                    mostrar_eliminado();
                    eliminados <- crear_contador(eliminados);
                    disponibles <- restar_disponibles(disponibles);
                SiNo
                    mostrar_sineliminar();
                FinSi
				
            De Otro Modo:
                Escribir "opcion no valida";
        FinSegun
		
        Escribir "desea seguir utilizando el sistema (si/no)";
        Leer respuesta;
		
    FinMientras
	
    mostrar_resultados(creados, eliminados, disponibles);
	
FinAlgoritmo