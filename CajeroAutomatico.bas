` Cajero Automatico

symbol pinIngresado = w5
symbol intentos = b1
symbol saldo = w1
symbol opcion = b4
symbol monto = w3

saldo = 100
intentos = 0

` podemos declarar una funcion o bloque de codigo aparte de "main:" para segmentar mas el codigo del programa principal
inicio:
sertxd("Cajero automatico", 13, 10)

pin:
sertxd("Ingrese PIN de 3 digitos: ", 13, 10)
serrxd pinIngresado

if pinIngresado = 123 then
` la palabra reservada goto nos sive para que el programa salte a otra parte del codigo, siempre y cuando se ejecute la linea donde esta
    goto menu
else
    intentos = intentos + 1
    sertxd("PIN incorrecto", 13, 10)
endif

if intentos >= 3 then
    sertxd("Tarjeta bloqueada. Fin del programa.", 13, 10)
    end
endif

goto pin

menu:
sertxd("Bienvenido a tu cuenta", 13, 10)
sertxd("1. Consultar saldo", 13, 10)
sertxd("2. Depositar dinero", 13, 10)
sertxd("3. Retirar dinero", 13, 10)
sertxd("4. Salir", 13, 10)
sertxd("Seleccione opcion: ", 13, 10)

serrxd opcion

if opcion = 1 then
    goto consultar
endif

if opcion = 2 then
    goto depositar
endif

if opcion = 3 then
    goto retirar
endif

if opcion = 4 then
    goto salir
endif

goto menu

consultar:
sertxd("Saldo actual: ", #saldo, 13, 10)
goto menu

depositar:
sertxd("Ingrese monto a depositar: ", 13, 10)
serrxd monto

if monto > 0 then
    saldo = saldo + monto
    sertxd("Deposito realizado", 13, 10)
else
    sertxd("Monto invalido", 13, 10)
endif

goto menu

retirar:
sertxd("Ingrese monto a retirar: ", 13, 10)
serrxd monto

if monto > saldo then
    sertxd("Error: Fondos insuficientes.", 13, 10)
else
    saldo = saldo - monto
    sertxd("Retiro realizado", 13, 10)
endif

goto menu

salir:
sertxd("Gracias por usar el cajero.", 13, 10)
end