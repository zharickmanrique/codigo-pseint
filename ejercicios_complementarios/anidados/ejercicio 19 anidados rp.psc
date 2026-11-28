Algoritmo ejercicio_19
	// Crea un programa que permita controlar la entrega de implementos deportivos durante una jornada. Utiliza un ciclo Para para registrar 5 jornadas y un ciclo Mientras para realizar entregas en cada jornada hasta que el encargado decida finalizar. Utiliza Segun para seleccionar el implemento: balón, raqueta, uniforme o casco. Solicita la cantidad entregada y utiliza Si/Sino para identificar si existen suficientes unidades en inventario. Al finalizar, muestra las unidades entregadas y las que quedaron disponibles.
	Definir implemento, respuesta Como Caracter;
    Definir cantidad, balones, raquetas, uniformes, cascos Como Entero;
    Definir entregados, disponibles, i Como Entero;
	
	balones<-30;
	raquetas<-25;
	uniformes<-20;
	cascos<-15;
	
	Para i<-1 Hasta 5 Con Paso 1 Hacer
        Escribir "jornada:" + ConvertirATexto(i);
		
		respuesta<-"si";
		
        Mientras respuesta = "si" Hacer
            Escribir "ingrese el implemento que deseas elegir (B=balon, R=raqueta, U=uniforme, C=casco)";
            Leer implemento;
			
            Escribir "ingrese la cantidad que desea entregar";
            Leer cantidad;
			
            Segun implemento Hacer
                caso "B":
                    disponibles<-balones;
                caso "R":
                    disponibles<-raquetas;
                caso "U":
                    disponibles<-uniformes;
                caso "C":
                    disponibles<-cascos;
            FinSegun
			
            Si cantidad <= disponibles Entonces
                Escribir "entrega realizada correctamente";
                entregados<-entregados + cantidad;
				
                Segun implemento Hacer
                    caso "B":
						balones<-balones - cantidad;
                    caso "R":
						raquetas<-raquetas - cantidad;
                    caso "U":
						uniformes<-uniformes - cantidad;
                    caso "C":
						cascos<-cascos - cantidad;
                FinSegun
            Sino
                Escribir "no hay suficientes unidades en inventario";
            FinSi
			
            Escribir "desea realizar otra entrega en esta jornada? (si/no)";
            Leer respuesta;
        FinMientras
    FinPara
	
    Escribir "unidades entregadas:" + ConvertirATexto(entregados);
    Escribir "balones disponibles:" + ConvertirATexto(balones);
    Escribir "raquetas disponibles:" + ConvertirATexto(raquetas);
    Escribir "uniformes disponibles:" + ConvertirATexto(uniformes);
    Escribir "cascos disponibles:" + ConvertirATexto(cascos);

FinAlgoritmo
