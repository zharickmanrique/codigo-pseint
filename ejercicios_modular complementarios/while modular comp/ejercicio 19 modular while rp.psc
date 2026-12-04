//Una estación de servicio necesita simular el llenado del tanque de un vehículo. El tanque tiene una capacidad de 50 litros y comienza vacío. El usuario deberá indicar cuántos litros desea agregar en cada operación. Mientras el tanque no esté lleno, podrá continuar agregando combustible. El programa deberá impedir que la cantidad ingresada supere la capacidad disponible.	
	
Funcion capacidad <- ingresar_capacidad
	Definir capacidad Como Real;
	Escribir " ingrese la capacidad de combustible que desea agregar";
	Leer capacidad;
Fin Funcion

Funcion litros <- calcular_litros(litros, capacidad)
	litros <- litros + capacidad;
FinFuncion

Funcion mostrar_capacidad
	Escribir " no puede superar la capacidad del tanque";
FinFuncion

Funcion mostrar_lleno
	Escribir " el tanque esta lleno";
FinFuncion

Algoritmo llenado_tanque
	Mientras litros < 50 Hacer
		capacidad <- ingresar_capacidad();
		
		Si litros + capacidad <= 50 
			litros <- calcular_litros(litros, capacidad);
		SiNo
			mostrar_capacidad();
		Fin Si
	Fin Mientras
	mostrar_lleno();
	
FinAlgoritmo
