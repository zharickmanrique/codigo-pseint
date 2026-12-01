Funcion numero <- GenerarNumero
    numero <- Aleatorio(1,100)
FinFuncion

Funcion intento <- PedirNumero
    Definir intento Como Entero
    Escribir "Ingrese un número entre 1 y 100:"
    Leer intento
FinFuncion

Funcion MostrarPista(intento, numeroSecreto)
    Si intento < numeroSecreto Entonces
        Escribir "El número secreto es mayor."
    Sino
        Si intento > numeroSecreto Entonces
            Escribir "El número secreto es menor."
        Sino
            Escribir "¡Felicidades! Has adivinado el número."
        FinSi
    FinSi
FinFuncion

Algoritmo JuegoAdivinanza
	
    Definir numeroSecreto, intento Como Entero
	
    numeroSecreto <- GenerarNumero()
    intento <- 0
	
    Mientras intento <> numeroSecreto Hacer
        intento <- PedirNumero()
        MostrarPista(intento, numeroSecreto)
    FinMientras
	
    Escribir "Fin del juego."
	
FinAlgoritmo