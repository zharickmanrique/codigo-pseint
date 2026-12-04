// Una aplicación necesita verificar la identidad de un usuario mediante un código numérico de cuatro cifras. El programa deberá solicitar el código y comprobar que tenga exactamente cuatro dígitos. Mientras no cumpla esta condición, deberá solicitarlo nuevamente. Cuando sea válido, deberá permitir continuar.

Funcion codigo <- ingresar_codigo
    Definir codigo Como Entero;
    Escribir "Ingrese un codigo de cuatro cifras";
    Leer codigo;
FinFuncion

Funcion mostrar_codigoinvalido
    Escribir "codigo invalido, debe tener cuatro cifras";
FinFuncion

Funcion mostrar_codigovalido
	Escribir "codigo valido, puede continuar";
FinFuncion

Algoritmo verificar_identidad
	codigo <- ingresar_codigo();
	
    Mientras codigo < 1000 O codigo > 9999 Hacer
        mostrar_codigoinvalido();
        codigo <- ingresar_codigo();
    FinMientras
	mostrar_codigovalido();
FinAlgoritmo