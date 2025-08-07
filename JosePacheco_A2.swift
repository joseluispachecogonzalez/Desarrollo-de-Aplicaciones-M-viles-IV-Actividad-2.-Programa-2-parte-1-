var saldo: Double = 0.0
var aux: String = ""
var opcionIngresada: String = ""

// Realizar depósito
func deposito() {
    print("Ingrese la cantidad a depositar:\n")
    aux = readLine()!
    opcionIngresada = aux
    if let cantidad = Double(opcionIngresada), cantidad > 0 {
        saldo += cantidad
        print("Depósito realizado con éxito.\n")
    } else {
        print("Ingrese una cantidad válida.\n")
    }
}

// Menú de opciones
repeat {
    print("""
    Bienvenido a Banco Mexicano
    1. Depositar efectivo
    2. Retirar efectivo 
    3. Consultar saldo
    4. Salir
    """)
    print("\n")
    print("Ingrese una opción:")
    aux = readLine()!
    opcionIngresada = aux

    switch opcionIngresada {
    case "1":
        deposito()
        print("\n¿Desea continuar con otra operación?")
        aux = readLine()!
        opcionIngresada = aux

        if opcionIngresada == "no" || opcionIngresada == "NO" ||
           opcionIngresada == "n"  || opcionIngresada == "N"  ||
           opcionIngresada == "No" || opcionIngresada == "nO" {
            print("Cerrando sesión, gracias por su visita.")
            opcionIngresada = "4"
        } else {
            opcionIngresada = ""
        }

    case "2":
        print("Retirar efectivo (próximamente)\n")

    case "3":
        print("Consultar saldo (próximamente)\n")

    case "4":
        print("Gracias por su visita.")

    default:
        print("Opción inválida\n")
    }

} while opcionIngresada != "4"
