// Desarrolla un programa que permita registrar 10 residuos. Para cada uno, solicita su peso y muestra un menú para seleccionar su tipo: plástico, papel, vidrio u orgánico. Utiliza Segun para identificar el tipo de residuo y Si/Sino para determinar si puede ingresar al proceso de reciclaje, teniendo en cuenta que los residuos deben pesar más de cero y no superar los 5 kg. Al finalizar, muestra la cantidad de residuos registrados por categoría y cuántos fueron aceptados.

Funcion peso <- ingresar_peso
    Definir peso Como Real;
    Escribir "ingrese el peso del residuo";
    Leer peso;
FinFuncion

Funcion tiporesiduo <- ingresar_tipo
    Definir tiporesiduo Como Caracter;
    Escribir "ingrese el tipo de residuo (PL= plastico, P= papel, V= vidrio, O= organico)";
    Leer tiporesiduo;
FinFuncion

Funcion contador <- contar_residuo(contador)
    contador <- contador + 1;
FinFuncion

Funcion aceptados <- calcular_aceptados(aceptados)
    aceptados <- aceptados + 1;
FinFuncion

Funcion mostrar_resultados(plastico, papel, vidrio, organico, aceptados)
    Escribir "cantidad de residuos de plastico: " + ConvertirATexto(plastico);
    Escribir "cantidad de residuos de papel: " + ConvertirATexto(papel);
    Escribir "cantidad de residuos de vidrio: " + ConvertirATexto(vidrio);
    Escribir "cantidad de residuos organicos: " + ConvertirATexto(organico);
    Escribir "cantidad de residuos aceptados: " + ConvertirATexto(aceptados);
FinFuncion

Algoritmo registro_residuos
   Definir i Como Entero;
   
    Para i <- 1 Hasta 10 Con Paso 1 Hacer
		
        tiporesiduo <- ingresar_tipo();
		
        Segun tiporesiduo Hacer
            Caso "PL":
                Escribir "plastico, residuo elegido";
                plastico <- contar_residuo(plastico);
            Caso "P":
                Escribir "papel, residuo elegido";
                papel <- contar_residuo(papel);
            Caso "V":
                Escribir "vidrio, residuo elegido";
                vidrio <- contar_residuo(vidrio);
            Caso "O":
                Escribir "organico, residuo elegido";
                organico <- contar_residuo(organico);
            De Otro Modo:
                Escribir "tipo de residuo invalido";
        FinSegun
		
        peso <- ingresar_peso()
		
        Si peso > 0 Y peso <= 5 Entonces
            Escribir "puede ingresar al proceso de reciclaje";
            aceptados <- calcular_aceptados(aceptados);
        SiNo
            Escribir "no puede ingresar al proceso de reciclaje";
        FinSi
		
    FinPara
    mostrar_resultados(plastico, papel, vidrio, organico, aceptados);
	
FinAlgoritmo