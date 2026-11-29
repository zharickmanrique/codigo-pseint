Funcion peso <- ingresar_peso
	Definir peso Como Real;
	Escribir "ingrese su peso";
	Leer peso;
Fin Funcion

Funcion altura <- ingresar_altura
	Definir altura Como Real;
	Escribir "ingresa tu altura";
	Leer altura;
FinFuncion

Funcion imc <- calcular_imc(peso, altura)
	Definir imc Como Real;
	imc <- peso / (altura*altura);
FinFuncion

Funcion mostrar_imc(imc)
	Escribir " su imc es: " + ConvertirATexto(imc);
FinFuncion

Funcion categoria <- calcular_categoria(imc)
	Definir categoria Como Entero
	Si imc < 18.5 Entonces
		categoria <- 1;
	SiNo
		Si imc < 24.9 Entonces
			categoria <- 2;
		SiNo
			Si imc < 29.9 Entonces
				categoria <- 3;
			SiNo
				categoria <- 4;
			FinSi
		FinSi
	FinSi	
FinFuncion

Funcion mostrar_categoria(categoria)
	Segun categoria Hacer
		caso 1:
			Escribir " segun el imc tienes bajo peso";
		caso 2:
			Escribir "segun el imc tienes peso normal";
		caso 3:
			Escribir " segun el imc tienes sobrepeso";
		caso 4:
			Escribir " segun el imc tienes obesidad";
		De Otro Modo:
			Escribir "categoria no valida";
	Fin Segun	
FinFuncion

Algoritmo nutricionista
	peso <- ingresar_peso();
	altura <- ingresar_altura();
	imc <- calcular_imc(peso, altura);
	mostrar_imc(imc);
	categoria <- calcular_categoria(imc);
	mostrar_categoria(categoria);
FinAlgoritmo
