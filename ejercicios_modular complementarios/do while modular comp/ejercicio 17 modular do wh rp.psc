// Crea un programa que simule el funcionamiento de una puerta automática. El sistema deberá preguntar si detecta una persona. Si la respuesta es sí, abrirá la puerta y mostrará un mensaje. Después deberá preguntar nuevamente si detecta a otra persona. El proceso terminará cuando no se detecte a nadie y la puerta se cerrará.

Funcion respuesta <- ingresar_respuesta
    Definir respuesta Como Caracter;
    Escribir "¿se detecta una persona? (si/no)";
    Leer respuesta;
FinFuncion

Funcion mostrar_puertaabierta
    Escribir "persona detectada, puerta abierta";
FinFuncion

Funcion mostrar_nodetectada
    Escribir "no se detecta a nadie";
FinFuncion

Funcion mostrar_puertacerrada
    Escribir "puerta cerrada";
FinFuncion

Algoritmo puerta_automatica
    Definir respuesta Como Caracter;
	respuesta <- "no";
    Repetir
        respuesta <- ingresar_respuesta();
		
        Si respuesta = "si" Entonces
            mostrar_puertaabierta();
        SiNo
            mostrar_nodetectada();
        FinSi
		
    Hasta Que respuesta = "no"
	mostrar_puertacerrada();
	
FinAlgoritmo