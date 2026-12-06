// Crea un programa que permita controlar la entrega de implementos deportivos durante una jornada. Utiliza un ciclo Para para registrar 5 jornadas y un ciclo Mientras para realizar entregas en cada jornada hasta que el encargado decida finalizar. Utiliza Segun para seleccionar el implemento: balón, raqueta, uniforme o casco. Solicita la cantidad entregada y utiliza Si/Sino para identificar si existen suficientes unidades en inventario. Al finalizar, muestra las unidades entregadas y las que quedaron disponibles.

Funcion implemento <- ingresar_implemento
	Definir implemento Como Caracter;
	Escribir "ingrese el implemento (B=balon, R=raqueta, U=uniforme, C=casco)";
	Leer implemento;
FinFuncion

Funcion cantidad <- ingresar_cantidad
	Definir cantidad Como Entero;
	Escribir "ingrese la cantidad que desea entregar";
	Leer cantidad;
FinFuncion

Funcion balones <- calcular_balones(balones, cantidad)
	balones <- balones - cantidad;
FinFuncion

Funcion raquetas <- calcular_raquetas(raquetas, cantidad)
	raquetas <- raquetas - cantidad;
FinFuncion

Funcion uniformes <- calcular_uniformes(uniformes, cantidad)
	uniformes <- uniformes - cantidad;
FinFuncion

Funcion cascos <- calcular_cascos(cascos, cantidad)
	cascos <- cascos - cantidad;
FinFuncion

Funcion entregados <- calcular_entregados(entregados, cantidad)
	entregados <- entregados + cantidad;
FinFuncion

Funcion mostrar_resultados(entregados, balones, raquetas, uniformes, cascos)
	Escribir "unidades entregadas: " + ConvertirATexto(entregados);
	Escribir "balones disponibles: " + ConvertirATexto(balones);
	Escribir "raquetas disponibles: " + ConvertirATexto(raquetas);
	Escribir "uniformes disponibles: " + ConvertirATexto(uniformes);
	Escribir "cascos disponibles: " + ConvertirATexto(cascos);
FinFuncion

Algoritmo control_implementos
	Definir respuesta Como Caracter;
	Definir cantidad, balones, raquetas, uniformes, cascos Como Entero;
	Definir entregados, disponibles, i Como Entero;
	
	balones <- 30;
	raquetas <- 25;
	uniformes <- 20;
	cascos <- 15;
	
	Para i <- 1 Hasta 5 Con Paso 1 Hacer
		Escribir "jornada: " + ConvertirATexto(i);
		
		respuesta <- "si";
		
		Mientras respuesta = "si" Hacer
			implemento <- ingresar_implemento();
			cantidad <- ingresar_cantidad();
			
			Segun implemento Hacer
				Caso "B":
					disponibles <- balones;
				Caso "R":
					disponibles <- raquetas;
				Caso "U":
					disponibles <- uniformes;
				Caso "C":
					disponibles <- cascos;
				De Otro Modo:
					Escribir "implemento no valido";
			FinSegun
			
			Si cantidad <= disponibles Entonces
				Escribir "entrega realizada correctamente";
				entregados <- calcular_entregados(entregados, cantidad);
				
				Segun implemento Hacer
					Caso "B":
						balones <- calcular_balones(balones, cantidad);
					Caso "R":
						raquetas <- calcular_raquetas(raquetas, cantidad);
					Caso "U":
						uniformes <- calcular_uniformes(uniformes, cantidad);
					Caso "C":
						cascos <- calcular_cascos(cascos, cantidad);
				FinSegun
			SiNo
				Escribir "no hay suficientes unidades en inventario";
			FinSi
			
			Escribir "desea realizar otra entrega en esta jornada? (si/no)";
			Leer respuesta;
		FinMientras
	FinPara
	mostrar_resultados(entregados, balones, raquetas, uniformes, cascos);
	
FinAlgoritmo