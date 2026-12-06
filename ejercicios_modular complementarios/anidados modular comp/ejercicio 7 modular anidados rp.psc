// Crea un programa que permita registrar usuarios que contratan un servicio de internet. Utiliza un ciclo `Mientras` para registrar varios usuarios y `Segun` para seleccionar el plan contratado: básico, estándar, premium o empresarial. Solicita la cantidad de dispositivos conectados y utiliza condiciones para determinar si el usuario supera el límite permitido por su plan. Al finalizar, muestra cuántos usuarios contrataron cada plan.

Funcion plan <- ingresar_plan
    Definir plan Como Caracter;
    Escribir "ingrese el plan contratado (B= basico, E= estandar, P= premium, M= empresarial)";
    Leer plan;
FinFuncion

Funcion dispositivos <- ingresar_dispositivos
    Definir dispositivos Como Entero;
    Escribir "ingrese la cantidad de dispositivos conectados";
    Leer dispositivos;
FinFuncion

Funcion basico <- contar_basico(basico)
    basico <- basico + 1;
FinFuncion

Funcion estandar <- contar_estandar(estandar)
    estandar <- estandar + 1;
FinFuncion

Funcion premium <- contar_premium(premium)
    premium <- premium + 1;
FinFuncion

Funcion empresarial <- contar_empresarial(empresarial)
    empresarial <- empresarial + 1;
FinFuncion

Funcion mostrar_superalimite
    Escribir "supera el limite permitido";
FinFuncion

Funcion mostrar_dentrolimite
    Escribir "esta dentro del limite permitido";
FinFuncion

Funcion mostrar_resultados(basico, estandar, premium, empresarial)
    Escribir "cantidad de usuarios con plan basico: " + ConvertirATexto(basico);
    Escribir "cantidad de usuarios con plan estandar: " + ConvertirATexto(estandar);
    Escribir "cantidad de usuarios con plan premium: " + ConvertirATexto(premium);
    Escribir "cantidad de usuarios con plan empresarial: " + ConvertirATexto(empresarial);
FinFuncion

Algoritmo servicio_internet
    Definir respuesta Como Caracter;
    Definir basico, estandar, premium, empresarial Como Entero;
    respuesta <- "si";
	
    Mientras respuesta = "si" Hacer
		
        plan <- ingresar_plan();
		
        Segun plan Hacer
            Caso "B":
                Escribir "plan basico seleccionado";
                basico <- contar_basico(basico);
                dispositivos <- ingresar_dispositivos();
				
                Si dispositivos > 3 Entonces
                    mostrar_superalimite();
                SiNo
                    mostrar_dentrolimite();
                FinSi
				
            Caso "E":
                Escribir "plan estandar seleccionado";
                estandar <- contar_estandar(estandar);
                dispositivos <- ingresar_dispositivos();
				
                Si dispositivos > 4 Entonces
                    mostrar_superalimite();
                SiNo
                    mostrar_dentrolimite();
                FinSi
				
            Caso "P":
                Escribir "plan premium seleccionado";
                premium <- contar_premium(premium);
                dispositivos <- ingresar_dispositivos();
				
                Si dispositivos > 10 Entonces
                    mostrar_superalimite();
                SiNo
                    mostrar_dentrolimite();
                FinSi
				
            Caso "M":
                Escribir "plan empresarial seleccionado";
                empresarial <- contar_empresarial(empresarial);
                dispositivos <- ingresar_dispositivos();
				
                Si dispositivos > 15 Entonces
                    mostrar_superalimite();
                SiNo
                    mostrar_dentrolimite();
                FinSi
				
            De Otro Modo:
                Escribir "plan no valido";
        FinSegun
		
        Escribir "desea seguir registrando usuarios (si/no)";
        Leer respuesta;
		
    FinMientras
	
    mostrar_resultados(basico, estandar, premium, empresarial);
	
FinAlgoritmo
