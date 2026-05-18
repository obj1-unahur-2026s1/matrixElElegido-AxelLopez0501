import nave.*

object neo {
    var energia = 100

    method getVitalidad() {
        return energia / 10
    }
    method saltar(){
        energia /= 2
    }

    method subirseALaNave() {
        nave.subir(self)
    }

    method bajarseDeLaNave() {
        nave.bajar(self)
    }

    method esElElegido() {
        return true
    }
}

object morfeo {
    var vitalidad = 8
    var estaCansado = true
    
    method getVitalidad() {
        return vitalidad
    }

    method saltar(){
        estaCansado = !estaCansado
        vitalidad -= 1
    }

    method subirseALaNave() {
        nave.subir(self)
    }

    method bajarseDeLaNave() {
        nave.bajar(self)
    }
    
    method esElElegido() {
        return false
    }
}

object trinity {
    method getVitalidad() {
        return 0
    }
    
    method subirseALaNave() {
        nave.subir(self)
    }

    method bajarseDeLaNave() {
        nave.bajar(self)
    }
    
    method saltar() {}

    method esElElegido() {
        return false
    }
}