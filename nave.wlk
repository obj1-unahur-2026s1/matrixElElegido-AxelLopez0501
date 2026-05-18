import personajes.*

object nave {
    const pasajeros = [neo, morfeo, trinity]

    method subir(unPasajero) {
        if (pasajeros.contains(unPasajero)) {
            self.error("Ya está subido en la nave")
        }
        else {
            pasajeros.add(unPasajero)
        }
    }
    method bajar(unPasajero) {
        if (!pasajeros.contains(unPasajero)) {
            self.error("No está subido en la nave")
        }
        else {
            pasajeros.remove(unPasajero)
        }
    }

    method cantPasajeros() {
        return pasajeros.size()
    }

    method pasajeroConMayorVitalidad() {
        return pasajeros.max({p => p.getVitalidad()})
    }

    method pasajeroConMenorVitalidad() {
        return pasajeros.min({p => p.getVitalidad()})
    }

    method estaEquilibrada() {
        return self.pasajeroConMayorVitalidad() < self.pasajeroConMenorVitalidad() * 2
    }

    method estaElElegido() {
        return pasajeros.any({p => p.esElElegido()})
    }

    method chocar() {
        pasajeros.forEach({p => p.saltar()})
        pasajeros.clear()
    }

    method acelerar() {
        const sinElegido = pasajeros.filter({p => !p.esElElegido()})
        sinElegido.forEach({p => p.saltar()})
    }
}