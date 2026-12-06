// Desarrolla un programa que permita registrar mediciones del nivel de pH del agua. Utiliza Repetir/Hasta Que para ingresar varias mediciones hasta que el usuario decida terminar. Utiliza Si/Sino para clasificar cada medición: ácida (menor que 7), neutra (igual a 7) o alcalina (mayor que 7). Al finalizar, muestra la cantidad de mediciones de cada clasificación y el promedio del pH registrado.

Funcion ph <- ingresar_ph
    Definir ph Como Real;
    Escribir "ingresa el nivel de pH del agua";
    Leer ph;
FinFuncion

Funcion cantidad <- calcular_cantidad(cantidad)
    cantidad <- cantidad + 1;
FinFuncion

Funcion suma <- calcular_suma(suma, ph)
    suma <- suma + ph;
FinFuncion

Funcion acidas <- calcular_acidas(acidas)
    acidas <- acidas + 1;
FinFuncion

Funcion neutras <- calcular_neutras(neutras)
    neutras <- neutras + 1;
FinFuncion

Funcion alcalinas <- calcular_alcalinas(alcalinas)
    alcalinas <- alcalinas + 1;
FinFuncion

Funcion promedio <- calcular_promedio(suma, cantidad)
    promedio <- suma / cantidad;
FinFuncion

Funcion mostrar_resultados(acidas, neutras, alcalinas, promedio)
	Escribir "cantidad de mediciones acidas:" + ConvertirATexto(acidas);
	Escribir "cantidad de mediciones neutras:" + ConvertirATexto(neutras);
	Escribir "cantidad de mediciones alcalinas:" + ConvertirATexto(alcalinas);
	Escribir "promedio del pH registrado:" + ConvertirATexto(promedio);
FinFuncion

Algoritmo Registro_PH
    Definir respuesta Como Caracter;
    Definir acidas, neutras, alcalinas, cantidad Como Entero;
	
    respuesta <- "si";
	
    Repetir
        ph <- ingresar_ph();
		
        cantidad <- calcular_cantidad(cantidad);
        suma <- calcular_suma(suma, ph);
		
        Si ph < 7 Entonces
            Escribir "la medicion es acida";
            acidas <- calcular_acidas(acidas);
        Sino
            Si ph = 7 Entonces
                Escribir "la medicion es neutra";
                neutras <- calcular_neutras(neutras);
            Sino
                Escribir "la medicion es alcalina";
                alcalinas <- calcular_alcalinas(alcalinas);
            FinSi
        FinSi
		
        Escribir "desea registrar otra medicion (si/no)";
        Leer respuesta;
    Hasta Que respuesta = "no"
	
    promedio <- calcular_promedio(suma, cantidad);
	mostrar_resultados(acidas, neutras, alcalinas, promedio);
   
FinAlgoritmo
