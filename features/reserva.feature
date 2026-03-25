Feature: Cambio de País en Origen

@test_finalizar_busqueda
  Scenario: Completar búsqueda de vuelos y continuar
    Given que el usuario navega a "https://booking.betauat.dgital.com/?accessToken=0BC4CB65A95F446A964E05609AEE86A0"
    When hace clic en el campo de origen "Desde"
    And si el país es "Chile" cambia a "Argentina"
    And selecciona la ciudad "Buenos Aires"
    And selecciona el destino "Córdoba"
    And selecciona la fecha de ida para hoy y regreso en 4 días
    And hace clic en el botón Continuar
    Then el sistema debe cargar la página de selección de vuelos
    And selecciona el primer vuelo de ida disponible
    Then el resumen de compra debe actualizarse
    And selecciona el primer vuelo de ida disponible
    And confirma el bundle de ida con "¡Lo quiero!"
    Then el sistema debe permitir continuar al vuelo de regreso
    And selecciona el primer vuelo de vuelta disponible
    And confirma el bundle de vuelta con "¡Lo quiero!"
    And hace clic en el botón continuar para ir a pasajeros
    Then el sistema debe mostrar la pantalla de equipaje
    And selecciona que no desea equipaje adicional
    And hace clic en el botón continuar de equipaje
    Then el sistema debe mostrar la pantalla de datos del pasajero