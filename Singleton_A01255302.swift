import Foundation
//Por Araceli Ruiz Sánchez A01255302

// Problema: Configuración Única de Juego
//
// Imagina que estás desarrollando un videojuego y necesitas asegurarte de que
// solo exista una única configuración global del juego en todo momento.
//
// Esta configuración debe incluir parámetros como:
// - la dificultad ("fácil", "medio", "difícil")
// - el volumen del sonido (0-100)
// - la resolución de pantalla (por ejemplo, "1920x1080", "1280x720")
//
// Para garantizar que no se creen múltiples instancias de esta configuración
// y que todos los componentes del juego usen la misma, debes implementar
// el patrón Singleton.

enum Difficulty: String {
    case facil = "fácil"
    case medio = "medio"
    case dificil = "difícil"
}

enum Resolution: String {
    case fullHD = "1920x1080"
    case hd = "1280x720"
    case quadHD = "2560x1440"
}

// Ejercicio:
//
// Modifica y extiende el código base del Singleton para crear una clase GameConfig que:
//
// 1. Asegure que solo exista una única instancia de la configuración del juego.
// 2. Permita establecer y obtener los valores de dificultad, volumen y resolución.
// 3. Incluya validaciones básicas:
//    - volumen entre 0 y 100
//    - resoluciones predefinidas
//    - dificultad válida
// 4. Proporcione un ejemplo de uso en el código.

class GameConfig {
    
    static let shared = GameConfig()
    
    private var difficulty: Difficulty
    private var volume: Int
    private var resolution: Resolution
    
    private let validDifficulties = [Difficulty.facil, .medio, .dificil]
    private let validResolutions = [Resolution.fullHD, .hd, .quadHD]
    
    private init(){
        self.difficulty = .medio
        self.volume = 67
        self.resolution = .quadHD
    }
    
    func setDifficulty(_ difficulty: String) {
        var isValid = false
        
        for d in validDifficulties {
            if d.rawValue == difficulty {
                self.difficulty = d
                isValid = true
                break
            }
        }
        
        if !isValid {
            print("Dificultad no válida")
        }
    }
    
    func setVolume(_ volume: Int) {
        if volume >= 0 && volume <= 100 {
            self.volume = volume
        } else {
            print("Error: El volumen debe estar entre 0 y 100")
        }
    }
    
    func setResolution(_ resolution: String) {
        var isValid = false
        
        for r in validResolutions {
            if r.rawValue == resolution {
                self.resolution = r
                isValid = true
                break
            }
        }
        
        if !isValid {
            print("Resolución no válida")
        }
    }
    
    func getDifficulty() -> String {
        return difficulty.rawValue
    }
    
    func getVolume() -> Int {
        return volume
    }
    
    func getResolution() -> String {
        return resolution.rawValue
    }
}

// Ejemplo de uso
//
// Obtener la única instancia de GameConfig
let config = GameConfig.shared

// Configurar valores
config.setDifficulty("medio")
config.setVolume(75)
config.setResolution("1280x720")

// Mostrar los valores
print("Dificultad: \(config.getDifficulty())")   // Salida: Dificultad: medio
print("Volumen: \(config.getVolume())")         // Salida: Volumen: 75
print("Resolución: \(config.getResolution())")  // Salida: Resolución: 1280x720

// Verificar que es la misma instancia
let config2 = GameConfig.shared
print("Misma instancia: \(config === config2)") // Salida: Misma instancia: true

// Probar validaciones
config.setVolume(150)                  // Error: el volumen debe estar entre 0 y 100.
config.setResolution("1024x768")       // Error: resolución no válida.
config.setDifficulty("extremo")        // Error: dificultad no válida.
