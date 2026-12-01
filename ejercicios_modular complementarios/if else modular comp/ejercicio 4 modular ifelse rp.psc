//una tienda necesita verificar si un cliente tiene una membresia activa para permitirle alquilar un videojuego con descuento o cobrarle la tarifa normal

Funcion membresia <- verificar_membresia
	Definir membresia Como Caracter
	Escribir " tienes membresia ativa: (si/no)";
	Leer membresia;
Fin Funcion

Funcion valido <- validar_membresia(membresia)
	Si membresia = "si" Entonces
		valido <- Verdadero;
	SiNo
		valido <- falso;
	Fin Si
FinFuncion

Funcion mostrar_membresiactiva
	Escribir " alquilar el videojuego con descuento";
FinFuncion

Funcion mostrar_sinmembresia
	Escribir " alquilar el videojuego con la tarifa normal"
FinFuncion

Algoritmo membresia_activa
	membresia <- verificar_membresia()
    valido <- validar_membresia(membresia)
	
	Si valido = Verdadero Entonces
		mostrar_membresiactiva()
	SiNo
		mostrar_sinmembresia()
	Fin Si
	
FinAlgoritmo
