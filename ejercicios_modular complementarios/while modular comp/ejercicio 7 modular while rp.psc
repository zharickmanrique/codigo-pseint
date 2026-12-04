// Un parqueadero tiene una capacidad máxima de 30 vehículos. El programa deberá registrar la entrada de cada automóvil y actualizar la cantidad de espacios ocupados. Mientras existan espacios disponibles, permitirá registrar nuevos vehículos. Cuando el parqueadero esté lleno, deberá informar que no es posible recibir más automóviles

Funcion cant <- ingresar_cant
	Definir cant Como Entero;
	Escribir " ingrese la cantidad de vehiculos que desea ingresar";
	Leer cant;
Fin Funcion

Funcion mostrar_espacios
	Escribir " hay espacios disponibles para ingresar vehiculos";
FinFuncion

Funcion capacidad <- calcular_capacidad(capacidad, cant)
	capacidad <- capacidad + cant;
FinFuncion

Funcion mostrar_capacidad(capacidad)
	Escribir " la cantidad de espacios ocupados es: " + ConvertirATexto(capacidad);
FinFuncion

Funcion mostrar_mensaje
	Escribir " no es posible registrar mas automoviles";
	Escribir " el parqueadero esta lleno";
FinFuncion

Algoritmo parqueadero
	Mientras capacidad < 30 Hacer
		mostrar_espacios();
		cant <- ingresar_cant();
		
		capacidad <- calcular_capacidad(capacidad, cant);
		si capacidad <= 30 Entonces
			mostrar_capacidad(capacidad);
		FinSi
	Fin Mientras
	mostrar_mensaje();
	
FinAlgoritmo
