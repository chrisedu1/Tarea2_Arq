main:
symbol numero1 = w0
symbol numero2 = w1
symbol resultado = w2
symbol opcion = w3

do
	
sertxd("Ingrese numero 1:", 13,10)
Serrxd numero1

sertxd("Ingrese numero 2:", 13,10)
serrxd numero2
	
sertxd("1) SUMAR :", 13,10)
sertxd("2) RESTAR :", 13,10)
sertxd("3) MULTIPLICAR :", 13,10)
sertxd("4) DIVIDIR :", 13,10)
sertxd("5) SALIR :", 13,10)

serrxd opcion


'if opcion = 1 THEN 
	'resultado = numero1 + numero2
	'sertxd("El resultado de la suma es de: ",#resultado, 13,10)
'END IF	
select case opcion 
case 1 
	resultado = numero1 + numero2
	sertxd("El resultado de la suma es de: ",#resultado, 13,10)
case 2 
	resultado = numero1 - numero2
	sertxd("El resultado de la resta es de: ",#resultado, 13,10)
case 3 
	resultado = numero1 * numero2
	sertxd("El resultado de la multiplicacion es de: ",#resultado, 13,10)
case 4
	if numero2 > 0 then 
		resultado = numero1 / numero2
		sertxd("El resultado de la division es de: ",#resultado, 13,10)
else 
	sertxd("No se puede dividir entre 0",#resultado, 13,10)
end if 
case 5
	sertxd("Salir",#resultado, 13,10)
	exit
else 
	sertxd("Seleccione una opcion valida",#resultado, 13,10)
end select 
loop
end