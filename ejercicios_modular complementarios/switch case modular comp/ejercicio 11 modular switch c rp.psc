//Un estudiante está desarrollando un programa que permita seleccionar una figura geométrica entre cuadrado, rectángulo, triángulo y círculo. Después de seleccionar la figura, el usuario deberá ingresar los datos necesarios para calcular su área. El programa deberá utilizar la opción elegida para realizar la operación correspondiente.	

Funcion figurageo <- elegir_figurageo
	Definir figurageo Como Caracter;
	Escribir " seleccione una figura geometrica (C=cuadrado, R= rectangulo, T= triangulo, O= circulo)";
	Leer figurageo;
Fin Funcion

Funcion lado <- ingresar_lado
	Definir lado Como Real;
	Escribir " ingrese el lado del cuadrado";
	Leer lado;
FinFuncion

Funcion areaC <- calcular_areaC(lado)
	Definir areaC como real;
	areac <- lado * lado;
FinFuncion

Funcion mostrar_areacuadrado(areaC)
	Escribir " el area del cuadrado es:" + ConvertirATexto(areaC);
FinFuncion

Funcion largo <- ingresar_largo
	Definir largo Como Real;
	Escribir " ingrese el largo del rectangulo";
	Leer largo;
FinFuncion

Funcion ancho <- ingresar_ancho
	Definir ancho Como Real;
	Escribir " ingrese el ancho del rectangulo";
	Leer ancho;
FinFuncion

Funcion areaR <- calcular_areaR(largo, ancho)
	Definir areaR Como Real;
	areaR <- largo * ancho;
FinFuncion

Funcion mostrar_arearectangulo(areaR)
	Escribir "el area del rectangulo es:" + ConvertirATexto(areaR);
FinFuncion

Funcion base <- ingresar_base
	Definir base Como Real;
	Escribir " ingrese la base del triangulo";
	Leer base;
FinFuncion

Funcion altura <- ingresar_altura
	Definir altura Como Real;
	Escribir " ingrese la altura del triangulo";
	Leer altura;
FinFuncion

Funcion areaT <- calcular_areaT(base, altura)
	Definir areaT Como Real;
	areaT <- base * altura / 2;
FinFuncion

Funcion mostrar_areatriangulo(areaT)
	Escribir " el area del triangulo es:" + ConvertirATexto(areaT);
FinFuncion

Funcion radio <- ingresar_radio
	Definir radio Como Real;
	Escribir "Ingrese el radio del circulo:";
	Leer radio;
FinFuncion

Funcion areaO <- calcular_areaO(base, altura)
	Definir areaO Como Real;
	areaO <- 3.1416 * radio * radio;
FinFuncion

Funcion mostrar_areacirculo(areaO)
	Escribir "El area del circulo es: " ConvertirATexto(areaO);
FinFuncion

Funcion mostrar_error
	Escribir "opcion no valida";
FinFuncion

Algoritmo figuras_geometricas
	figurageo <- elegir_figurageo();
	Segun figurageo Hacer
		caso "C":
			lado <- ingresar_lado();
			areaC <- calcular_areaC(lado);
			mostrar_areacuadrado(areaC);
		caso "R":
			largo <- ingresar_largo();
			ancho <- ingresar_ancho();
			areaR <- calcular_areaR(largo, ancho);
			mostrar_arearectangulo(areaR);
		Caso "T":
			base <- ingresar_base();
			altura <- ingresar_altura();
			areaT <- calcular_areaT(base, altura);
			mostrar_arearectangulo(areaT);
		caso "O":
			radio <- ingresar_radio();
            areaO <- calcular_areaO(base, altura);
            mostrar_arearectangulo(areaO);
		De Otro Modo:
			mostrar_error();
	Fin Segun
	
	
	
FinAlgoritmo
