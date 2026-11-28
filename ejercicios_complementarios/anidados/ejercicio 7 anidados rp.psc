Algoritmo ejercicio_7
	// Crea un programa que permita registrar usuarios que contratan un servicio de internet. Utiliza un ciclo `Mientras` para registrar varios usuarios y `Segun` para seleccionar el plan contratado: básico, estándar, premium o empresarial. Solicita la cantidad de dispositivos conectados y utiliza condiciones para determinar si el usuario supera el límite permitido por su plan. Al finalizar, muestra cuántos usuarios contrataron cada plan.
	Definir respuesta, plan Como Caracter;
	Definir dispositivos Como Entero;
	Definir basico, estandar, premium, empresarial Como Entero;
	
	respuesta<-"si";
	
	Mientras respuesta = "si" Hacer
		Escribir "ingrese el plan de servicio de internet contratado(B= basico, E= estandar, P= premium, M= empresarial)";
		Leer plan;
		
		Segun plan Hacer
			Caso "B":
				Escribir "plan basico seleccionado";
				basico<-basico + 1;
				Escribir "ingrese la cantidad de dispositivos conectados";
				Leer dispositivos;
				
				Si dispositivos > 3 Entonces
					Escribir "supera el limite permitido";
				Sino
					Escribir "esta dentro del limite permitido";
				FinSi
				
			Caso "E":
				Escribir "plan estandar seleccionado";
				estandar<-estandar + 1;
				Escribir "ingrese la cantidad de dispositivos conectados";
				Leer dispositivos;
				
				Si dispositivos > 4 Entonces
					Escribir "supera el limite permitido";
				Sino
					Escribir "esta dentro del limite permitido";
				FinSi
				
			Caso "P":
				Escribir "plan premium seleccionado";
				premium<-premium + 1;
				Escribir "ingrese la cantidad de dispositivos conectados";
				Leer dispositivos;
				
				Si dispositivos > 10 Entonces
					Escribir "supera el limite permitido";
				Sino
					Escribir "esta dentro del limite permitido";
				FinSi
				
			Caso "M":
				Escribir "plan empresarial seleccionado";
				empresarial<-empresarial + 1;
				Escribir "ingrese la cantidad de dispositivos conectados";
				Leer dispositivos;
				
				Si dispositivos > 15 Entonces
					Escribir "supera el limite permitido";
				Sino
					Escribir "esta dentro del limite permitido";
				FinSi
				
			De Otro Modo:
				Escribir "plan no valido";
		FinSegun
		
		Escribir "desea seguir registrando usuarios (si/no)";
		Leer respuesta;
	FinMientras
	
	Escribir "cantidad de usuarios con plan basico:" + ConvertirATexto(basico);
	Escribir "cantidad de usuarios con plan estandar:" + ConvertirATexto(estandar);
	Escribir "cantidad de usuarios con plan premium:" + ConvertirATexto(premium);
	Escribir "cantidad de usuarios con plan empresarial:" + ConvertirATexto(empresarial);
	

FinAlgoritmo
