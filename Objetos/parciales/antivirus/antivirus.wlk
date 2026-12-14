class Computadora {
    const carpetaApps = []
    const carpetaArchivos = []
    var antivirus = sinAntivirus

    method cambiarAntivirus(nuevoAntivirus) { antivirus = nuevoAntivirus }

    method agregarArchivo(archivo) { carpetaArchivos.add(archivo) }

    method eliminarArchivo(archivo) { carpetaArchivos.remove(archivo) }

    method instalarPrograma(programa) { carpetaApps.add(programa) }

    method desinstalarPrograma(programa) { carpetaApps.remove(programa) }

    method ejecutar(programa) {
        antivirus.procesar(programa)
        programa.ejecutarse(self)
    }

    method ataqueVirus(nombreVirus) { carpetaArchivos.forEach( { archivo => archivo.corromperse(nombreVirus) } ) }

    method ataqueRansomware(ransomware, extorsion) {
        ransomware.ocultar( self.archivosNoExtorsivos() )
        carpetaArchivos.clear()
        carpetaArchivos.add(extorsion)
    }

    method archivosNoExtorsivos() = carpetaArchivos.filter( { archivo => archivo.nombreArchivo() != "README" } )

    method tieneArchivosParaOcultar() = !self.archivosNoExtorsivos().isEmpty()

    method tieneComprobanteValido(cuenta) = carpetaArchivos.any( { archivo => archivo.esComprobanteValido(cuenta) } )

    method recibirArchivos(archivos) { carpetaArchivos.addAll(archivos) }
}

object sinAntivirus {       
    method procesar(programa) { } 
}

class Antivirus {
    const malwaresConocidos = []

    method esMalware(programa) = malwaresConocidos.contains( programa.nombre() )

    method detectaMalware(programa) = self.estaVigente() && self.esMalware(programa)

    method procesar(programa) {
        if( self.estaVigente() ) 
            self.analizar(programa)
    }

    method analizar(programa) {
        if ( self.esMalware(programa) )
            throw new DomainException(message = "Se ha detectado que el programa es un malware")
    }

    method actualizar(malware) { malwaresConocidos.add(malware) }

    method estaVigente()
}

class AntivirusGratuito inherits Antivirus {
    const fechaExpiracion

    override method estaVigente() = new Date() < fechaExpiracion
}

class AntivirusTrial inherits Antivirus {
    var chequeosDisponibles

    method usarChequeo() { chequeosDisponibles -= 1 } 

    override method estaVigente() = chequeosDisponibles > 0

    override method analizar(programa) {
        self.usarChequeo()
        super(programa)
    }

}

class AntivirusPago inherits Antivirus {
    override method estaVigente() = true
}


class Archivo {
    method pesoEnMb() 

    method nombreArchivo()

    method corromperse(nombreVirus)

    method esComprobanteValido(cuenta) = false 
}

class ArchivoTexto inherits Archivo {
    var contenido
    const nombreArchivo

    override method pesoEnMb() =  ( contenido.length() + nombreArchivo.length() ) / 5   

    override method nombreArchivo() = nombreArchivo

    override method corromperse(nombreVirus) { contenido = nombreVirus }

    override method esComprobanteValido(cuenta) = self.esComprobanteDePago() && self.tieneCuenta(cuenta)

    method esComprobanteDePago() = nombreArchivo == "Comprobante de pago"

    method tieneCuenta(cuenta) = contenido.contains(cuenta)
}

class ArchivoImagen inherits Archivo {
    var descripcion
    var ancho
    var alto    
    const textoMalicioso = "Brad Pitt dentro de un caballo de madera gigante" 

    method resolucion() = ancho * alto

    override method nombreArchivo() = descripcion

    override method pesoEnMb() = self.resolucion() / 100    

    override method corromperse(nombreVirus) { 
        self.invertirResolucion() 
        descripcion = textoMalicioso
    }

    method invertirResolucion() {
        const aux = ancho
        ancho = alto
        alto = aux
    }
}

class ArchivoMusica inherits Archivo {
    const nombreCancion
    var artista
    const property fechaLanzamiento
    const pesoEnMb
    const protegido = "Pronta Entrega"

    override method pesoEnMb() = pesoEnMb

    override method nombreArchivo() = nombreCancion + " - " + artista

    override method corromperse(nombreVirus) { 
        if (nombreCancion != protegido) 
            artista = nombreVirus
    }
}


class Programa {
    const property nombre

    method ejecutarse(computadora)
}

class ProgramaNormal inherits Programa {
    override method ejecutarse(computadora) {
        const nuevoArchivo = new ArchivoTexto(contenido = "información muy importante para el trabajo", nombreArchivo = "datos." + nombre )
        computadora.agregarArchivo(nuevoArchivo)
    }
}

class Virus inherits Programa {
    override method ejecutarse(computadora) {
        computadora.ataqueVirus(nombre)
    }
}

class RansomWare inherits Programa {
    const bitcoins
    const cuenta
    const archivosOcultos = []

    method contenidoRansomware() = "Pagar " + bitcoins + " bitcoins a " + cuenta + " para recuperar sus archivos."

    override method ejecutarse(computadora) {
        if ( computadora.tieneComprobanteValido(cuenta) ) { 
            self.devolverArchivos(computadora)
        } 
        else if ( computadora.tieneArchivosParaOcultar() ) { 
            const readme = new ArchivoTexto(nombreArchivo = "README", contenido = self.contenidoRansomware())
            computadora.ataqueRansomware(self, readme)
        }
        else 
            throw new DomainException(message = "No se puede ejecutar el programa")
    }

    method devolverArchivos(computadora) {
        computadora.recibirArchivos(archivosOcultos)
        archivosOcultos.clear()
    }

    method ocultar(archivos) { archivosOcultos.addAll(archivos) }
}

object theUltimateAntivirusBenchmark {
    const programasNormales = []
    const malwares = []

    method aniadirProgramaNormal(programa) { programasNormales.add(programa) }

    method aniadirMalware(malware) { malwares.add(malware) }

    method mejorAntivirus(listaAntivirus) = listaAntivirus.max( { antivirus => self.aciertosAntivirus(antivirus) } )

    method aciertosAntivirus(antivirus) = self.aciertosMalwares(antivirus) + self.aciertosProgramaNormal(antivirus)

    method aciertosProgramaNormal(antivirus) = programasNormales.count( { programa => !antivirus.detectaMalware(programa) } )

    method aciertosMalwares(antivirus) = malwares.count( { malware => antivirus.detectaMalware(malware) } )
}