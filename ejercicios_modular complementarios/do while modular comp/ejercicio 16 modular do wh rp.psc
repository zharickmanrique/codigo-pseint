// Crea un programa que permita seleccionar dos colores primarios entre rojo, azul y amarillo. El sistema deberá mostrar el color secundario resultante de la combinación. Después preguntará si el usuario desea realizar otra mezcla. El proceso terminará cuando seleccione que no desea continuar.

Funcion color1 <- ingresar_color1
    Definir color1 Como Caracter;
    Escribir "ingrese el primer color (rojo, azul, amarillo)";
    Leer color1;
FinFuncion

Funcion color2 <- ingresar_color2
    Definir color2 Como Caracter;
    Escribir "ingrese el segundo color (rojo, azul, amarillo)";
    Leer color2;
FinFuncion

Funcion mostrar_morado
    Escribir "el color resultante es: morado";
FinFuncion

Funcion mostrar_naranja
    Escribir "el color resultante es: naranja";
FinFuncion

Funcion mostrar_verde
    Escribir "el color resultante es: verde";
FinFuncion

Funcion mostrar_combinacioninvalida
    Escribir "combinacion invalida, ingresa los colores mencionados";
FinFuncion

Algoritmo mezcla_colores
	Definir respuesta Como Caracter
	respuesta <- "no"
    Repetir
        color1 <- ingresar_color1();
        color2 <- ingresar_color2();
		
        Si (color1 = "rojo" Y color2 = "azul") O (color1 = "azul" Y color2 = "rojo") Entonces
            mostrar_morado();
        SiNo
            Si (color1 = "rojo" Y color2 = "amarillo") O (color1 = "amarillo" Y color2 = "rojo") Entonces
                mostrar_naranja();
            SiNo
                Si (color1 = "azul" Y color2 = "amarillo") O (color1 = "amarillo" Y color2 = "azul") Entonces
                    mostrar_verde()
                SiNo;
                    mostrar_combinacioninvalida();
                FinSi
            FinSi
        FinSi
		
        Escribir "desea realizar otra mezcla (si/no)";
        Leer respuesta;
		
    Hasta Que respuesta = "no"
FinAlgoritmo