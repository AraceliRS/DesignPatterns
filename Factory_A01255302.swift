import Foundation
//Por Araceli Ruiz Sánchez A01255302

// Problema: Fábrica de Procesadores de Pago
//
// Una plataforma de comercio electrónico necesita integrar distintos métodos
// de pago sin que el código cliente dependa de clases concretas.
//
// Los tipos de procesadores que se manejarán son:
//
// - Credit Card
// - PayPal
// - Bank Transfer
//
// Cada procesador debe poder:
// - validar un pago
// - procesar un pago
//
// El objetivo es aplicar el patrón Factory Method para que el cliente pueda
// solicitar un procesador específico sin conocer los detalles de su creación.


// Ejercicio:
//
// 1. Crear una interfaz o protocolo PaymentProcessor que defina los métodos:
//    - validatePayment(amount:)
//    - processPayment(amount:)
//
// 2. Diseñar una clase base PaymentProcessorCreator con un método
//    Factory Method llamado createProcessor().
//
// 3. Implementar clases concretas de procesadores:
//    - CreditCardProcessor
//    - PayPalProcessor
//    - BankTransferProcessor
//
// 4. Implementar clases concretas creadoras:
//    - CreditCardProcessorCreator
//    - PayPalProcessorCreator
//    - BankTransferProcessorCreator
//

// MARK: - Interfaz base para procesadores de pago

// TODO: Define the common interface for all payment processors
protocol PaymentProcessor {
  func validatePayment(_ amount: Double) -> Bool
  func processPayment(_ amount: Double) 
}

// TODO: Implementaciones concretas
final class CreditCardProcessor: PaymentProcessor {
  func validatePayment(_ amount: Double)-> Bool{
    print("Validating CREDIT CARD payment of $\(amount)")
    return amount > 0
  }

  func processPayment(_ amount: Double){
      print("Processing CREDIT CARD payment of $\(amount)")
  }
}

final class PayPalProcessor: PaymentProcessor {
    func validatePayment(_ amount: Double)-> Bool{
    print("Validating PAYPAL payment of $\(amount)")
    return amount > 0
  }

  func processPayment(_ amount: Double){
      print("Processing PAYPAL payment of $\(amount)")
  }
}

final class BankTransferProcessor: PaymentProcessor {
    func validatePayment(_ amount: Double) -> Bool {
    print("Validating BANK TRANSFER payment of $\(amount)")
    return amount > 0
  }

  func processPayment(_ amount: Double){
      print("Processing BANK TRANSFER payment of $\(amount)")
  }
}

// TODO: Define la clase base con el método de la fábrica 
protocol PaymentProcessorCreator {
  func createProcessor() -> PaymentProcessor 
}


// TODO: - Creadores concretos
final class CreditCardProcessorCreator: PaymentProcessorCreator {
    func createProcessor() -> PaymentProcessor {
        return CreditCardProcessor()
    }
}

final class PayPalProcessorCreator: PaymentProcessorCreator {
     func createProcessor() -> PaymentProcessor {
        return PayPalProcessor()
    }
}

final class BankTransferProcessorCreator: PaymentProcessorCreator {
    func createProcessor() -> PaymentProcessor {
        return BankTransferProcessor()
    }
}

// Create a client function that uses the factory method
func handlePayment(with creator: PaymentProcessorCreator, amount: Double) {
    let processor = creator.createProcessor()

    if processor.validatePayment(amount) {
        processor.processPayment(amount)
    } else {
        print("Payment validation failed for amount: $\(String(format: "%.2f", amount))")
    }
}

let creditCardCreator = CreditCardProcessorCreator()
let payPalCreator = PayPalProcessorCreator()
let bankTransferCreator = BankTransferProcessorCreator()

handlePayment(with: creditCardCreator, amount: 1200)
handlePayment(with: payPalCreator, amount: 8500)
handlePayment(with: bankTransferCreator, amount: 0)
handlePayment(with: bankTransferCreator, amount: 300)
