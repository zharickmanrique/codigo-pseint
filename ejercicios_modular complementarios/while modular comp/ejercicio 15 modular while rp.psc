// Una persona desea simular lanzamientos de un dado hasta obtener un seis. El programa deberá generar un resultado aleatorio entre uno y seis en cada lanzamiento. Mientras el resultado sea diferente de seis, deberá realizar otro lanzamiento. Cuando aparezca el seis, deberá mostrar el resultado final y la cantidad de lanzamientos realizados.

Funcion resultado <- generar_resultado
    Definir resultado Como Entero;
    resultado <- Aleatorio(1,6);
FinFuncion

Funcion cantlanzamientos <- calcular_lanzamientos(cantlanzamientos)
    cantlanzamientos <- cantlanzamientos + 1;
FinFuncion

Funcion mostrar_resultado(resultado)
    Escribir "el resultado del lanzamiento es: " + ConvertirATexto(resultado);
FinFuncion

Funcion mostrar_resultados(resultado, cantlanzamientos)
    Escribir "salio el numero 6";
    Escribir "resultado final: " + ConvertirATexto(resultado);
    Escribir "cantidad de lanzamientos: " + ConvertirATexto(cantlanzamientos);
FinFuncion

Algoritmo lanzamientos_dado
	
	Mientras resultado <> 6 Hacer
		resultado <- generar_resultado();
		cantlanzamientos <- calcular_lanzamientos(cantlanzamientos);
		
		mostrar_resultado(resultado);
	Fin Mientras
	mostrar_resultados(resultado, cantlanzamientos);
FinAlgoritmo
