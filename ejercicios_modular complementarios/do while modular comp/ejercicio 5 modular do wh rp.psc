// Crea un programa que simule una máquina expendedora de bebidas. El usuario podrá seleccionar entre diferentes bebidas, cada una con un precio establecido. El programa deberá permitir realizar compras hasta que el usuario seleccione la opción de finalizar. Al terminar, muestra el valor total de las compras y la cantidad de bebidas seleccionadas.	

Funcion bebida <- ingresar_bebida
    Definir bebida Como Caracter;
    Escribir "seleccione la bebida que quiere comprar: (G = gaseosa, J = jugo, A = agua)";
    Leer bebida;
FinFuncion

Funcion precio <- mostrar_precio(bebida)
    Definir precio Como Real;
    Segun bebida Hacer
        Caso "G":
            precio <- 5000;
        Caso "J":
            precio <- 3000;
        Caso "A":
            precio <- 2000;
    FinSegun
FinFuncion

Funcion valortotal <- calcular_valortotal(valortotal, precio)
    valortotal <- valortotal + precio;
FinFuncion

Funcion cantbebidas <- calcular_cantbebidas(cantbebidas)
    cantbebidas <- cantbebidas + 1;
FinFuncion

Funcion mostrar_bebidainvalida
    Escribir "tipo de bebida no valido";
FinFuncion

Funcion mostrar_resultados(valortotal, cantbebidas)
    Escribir "el valor total de la compra es: " + ConvertirATexto(valortotal);
    Escribir "la cantidad de bebidas seleccionadas es: " + ConvertirATexto(cantbebidas);
FinFuncion

Algoritmo maquina_expendedora
    Definir respuesta Como Caracter;
	respuesta <- "no";
    Repetir
        bebida <- ingresar_bebida();
		
        Segun bebida Hacer
            Caso "G":
                precio <- mostrar_precio(bebida);
                valortotal <- calcular_valortotal(valortotal, precio);
				cantbebidas <- calcular_cantbebidas(cantbebidas);
            Caso "J":
				precio <- mostrar_precio(bebida);
                valortotal <- calcular_valortotal(valortotal, precio);
				cantbebidas <- calcular_cantbebidas(cantbebidas);
            Caso "A":
				precio <- mostrar_precio(bebida);
                valortotal <- calcular_valortotal(valortotal, precio);
				cantbebidas <- calcular_cantbebidas(cantbebidas);
            De Otro Modo:
                mostrar_bebidainvalida();
        FinSegun
		
        Escribir "desea seguir comprando mas bebidas (si/no)";
        Leer respuesta;
		
    Hasta Que respuesta = "no"
	mostrar_resultados(valortotal, cantbebidas);
	
FinAlgoritmo