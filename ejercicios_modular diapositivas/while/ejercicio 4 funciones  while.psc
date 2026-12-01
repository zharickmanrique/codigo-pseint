funcion distanciatotal <- ingresardistancia
	Definir distanciatotal Como real
	Escribir " ingrese la distancia total del viaje en metros";
	Leer distanciatotal;
FinFuncion

Funcion velocidadpromedio <- ingresarvelocidadpromedio
	definir velocidadpromedio Como Real
	Escribir "ingrese la velocidad promedio del viaje en m/s";
	Leer velocidadpromedio;
FinFuncion

Funcion tiempo <- calculartiempo(distanciatotal, velocidadpromedio)
	definir tiempo Como Real
	tiempo<-distanciatotal/ velocidadpromedio
FinFuncion

Funcion mensaje <- crearmensaje(tiempo)
	definir mensaje Como Caracter
	mensaje = " el tiempo estimado de viaje es:" + ConvertirATexto(tiempo) + "horas";
FinFuncion

Funcion mostrar_mensaje(mensaje)
	escribir, mensaje
	
FinFuncion

Algoritmo velocidadpromediodelcoche
	definir respuesta Como Caracter
	
	respuesta<-"si";
	
	Mientras respuesta = "si" Hacer
		distanciatotal <- ingresardistancia()
		velocidadpromedio <- ingresarvelocidadpromedio()
		tiempo <- calculartiempo(distanciatotal, velocidadpromedio)
		mensaje <- crearmensaje(tiempo)
		mostrar_mensaje(mensaje)
		Escribir " desea agregar otro viaje? (si/No)";
		Leer respuesta;
		
	Fin Mientras
	Escribir " fin de la simulacion de viajes";
FinAlgoritmo
