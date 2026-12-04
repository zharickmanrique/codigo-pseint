// Una aplicación está descargando un archivo de 1.000 MB. El programa deberá iniciar con cero megabytes descargados y aumentar la cantidad descargada en cada actualización. Mientras no se complete la descarga, deberá mostrar el progreso. Cuando alcance los 1.000 MB, deberá informar que el archivo está listo.

Funcion cantmegabytes <- ingresar_cantmegabytes
    Definir cantmegabytes Como Real;
    Escribir "ingrese la cantidad descargada en cada actualizacion";
    Leer cantmegabytes;
FinFuncion

Funcion mostrar_mensaje
	Escribir " no puede superar el tamaño del archivo, ingrese otra cantidad";
FinFuncion

Funcion megabytes <- calcular_megabytes(megabytes, cantmegabytes)
    megabytes <- megabytes + cantmegabytes;
FinFuncion

Funcion mostrar_proceso(megabytes)
    Escribir "proceso de descarga: " + ConvertirATexto(megabytes) + " MB";
FinFuncion

Funcion mostrar_descarga
    Escribir "el archivo esta descargado";
FinFuncion

Algoritmo descarga_archivo
	Mientras megabytes < 1000 Hacer
        cantmegabytes <- ingresar_cantmegabytes();
		
        Mientras megabytes + cantmegabytes > 1000 Hacer
			mostrar_mensaje();
            cantmegabytes <- ingresar_cantmegabytes();
			
        FinMientras
		megabytes <- calcular_megabytes(megabytes, cantmegabytes);
		mostrar_proceso(megabytes);
    FinMientras
	mostrar_descarga();
FinAlgoritmo
