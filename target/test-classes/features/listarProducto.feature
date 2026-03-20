Feature: Gestionar productos

  Background:

    * configure ssl = false
    * url baseUrl
    #* call read('class path:token/token_cas.feature')


  #Scenario: listar productos
  #  Given path pathProducto
  #  When method get
  #  Then status 200
  #  And match response[0].id == 1
  #  And match response[0].nombre == "Camisa"
  #  And match response[*].nombre contains "Pantalones"
  #  And match response[*].nombre contains any ["Pantalones", "Camisa de seda"]
  #  And match response[*].precio contains 20.5
    # And match response[*].precio == [20.5,35,21.5]
  #  And match response[0].precio == 20.5
  #  And match response[0].email == "example@gmail.com"
  #  And match response[0].email contains "example@gmail."
  #  And match response[0].nombre contains only "Camisa"


  #   Scenario: validar status code 404
  #   Given path pathProductoIncorrecto
  #   When method get
  #   Then status 404

  #Scenario: listar productos utilizando en la cabecera token cas
  #  Given path pathProducto
  #  * header Authorization = access_token
  #  * header Content-Type = content_type
  #  When method get
  #  Then status 200

  Scenario: listar productos con query param
    Given path pathConsultarProducto
    * header Content-Type = contentType
    * header request-Id =  requestId
    * param id = '1'
    When method get
    Then status 200








