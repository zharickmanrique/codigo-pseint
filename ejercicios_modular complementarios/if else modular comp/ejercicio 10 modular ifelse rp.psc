// una fabrica necesita registar la cantidad de productos elaborados y el pago por cada unidad, el sistema debe calcular el pago total y determinar si alcanza una meta de mas de $200000 o si no la alcanza

Funcion cantproducto <- ingresar_cantproducto
	Definir cantproducto Como Entero;
	Escribir " ingresa la cantidad de productos elaborados";
	Leer cantproducto;
Fin Funcion

Funcion pago <- ingresar_pago
	Definir pago Como Real;
	Escribir "ingresa el pago del producto";
	Leer pago;
FinFuncion

Funcion pagototal <- calcular_pagototal(cantproducto, pago)
	Definir pagototal Como Real;
	pagototal <- cantproducto * pago;
FinFuncion

Funcion mostrar_pagototal(pagototal)
	Escribir " el pago total es:" + ConvertirATexto(pagototal);
FinFuncion

Funcion validar_pagototal(pagototal)
	Si pagototal >= 200000 Entonces
		Escribir " meta alcanzada";
	SiNo
		Escribir " meta no alcanzada";
	Fin Si
FinFuncion

Algoritmo fabrica
	cantproducto <- ingresar_cantproducto();
	pago <- ingresar_pago();
	pagototal <- calcular_pagototal(cantproducto, pago);
	mostrar_pagototal(pagototal);
	validar_pagototal(pagototal)
FinAlgoritmo
