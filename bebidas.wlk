object whisky {

    method rendimiento(unaDosis){

        return 0.9 ** unaDosis

    }
}

object terere {

    method rendimiento(unaDosis){

        return (0.1 * unaDosis).max(1)

    }
}

object cianuro {

    method rendimiento(unaDosis){

        return 0

    }
}

object licuadoDeFrutas {

  const ingredientes = #{}

  method agregarIngrediente(nuevoIngrediente){

    ingredientes.add(nuevoIngrediente)

  }

  method quitarIngrediente(ingredienteAQuitar){

    ingredientes.remove(ingredienteAQuitar)

  }

  method rendimiento(unaDosis) {

    return ingredientes.sum({ ingrediente => ingrediente.nutrientes()}) * (unaDosis / 1000)

  }

}


object aguaSaborizada {

  var bebida = whisky

  method bebida(unaBebida) {

    bebida = unaBebida

  }

  method rendimiento(unaDosis) {

    return 1 + bebida.rendimiento(unaDosis / 4)

  }

}

object coctel {

  const bebidas = #{}

  method agregarBebida(nuevaBebida){

    bebidas.add(nuevaBebida)

  }

  method quitarBebida(bebidaAQuitar){

    bebidas.remove(bebidaAQuitar)

  }

  method rendimiento(unaDosis) {

    if (bebidas.isEmpty()) {
      
      return 0
      
      } 
      
    else {

      return bebidas.fold(1, {acum, b => acum * b.rendimiento(unaDosis / self.cantidadDeBebidas())})

      }
        
  }

  method cantidadDeBebidas(){

    return bebidas.size()

  }
}