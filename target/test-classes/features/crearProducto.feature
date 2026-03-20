Feature: Gestionar la creacion de productos

  Background:
    * configure ssl = false
    * url baseUrl
    * def util = Java.type('org.example.util.Util')
    * def numAletorio = util.obtenerNumeroAleatorio()

  #Scenario: Crear productos desde archivo json
  #  Given path pathProducto
  #  * def reqBody = read('data/postProducto.json')
  #  And request reqBody
  #  When method post
  # Then status 201
  # * print 'Valor del response', response
  # And match response.nombre == "vestido de seda"



  #Scenario: Crear productos parametrizados

  #Given path pathProducto
  #And def reqBody = read ('data/postProductoParametrizado.json')
  #And set reqBody.id = 11
  #And set reqBody.nombre = "Abrigo"
  #And set reqBody.precio = 2500
  #And set reqBody.email = "example@gmail.com"
  #And request reqBody
  #When method post
  #Then status 201


 #Scenario Outline: Crear productos mediante una tabla
 #  Given  path pathProducto
 #  And def reqBody = read ('data/postProductoParametrizado.json')
 #  And set reqBody.id  = <id>
 #  And set reqBody.nombre = <nombre>
 #  And set reqBody.precio = <precio>
 #  And set reqBody.email = <email>
 #  And request reqBody
 #  When method post
 #  Then status 201
  # Examples:
   # | id | nombre              | precio | email               |
   #   | 15 | "saco"              | 1500 | "example@gmail.com" |
   #   | 16 | "ternos"            | 2500 | "example@gmail.com" |
   #   | 17 | "vestidos de noche" | 3500 | "example@gmail.com" |

Scenario: Crear productos mediante identificadores autogenerados
  Given path pathProducto
  And def reqBody = read ('data/postProductoParametrizado.json')
  And set reqBody.id = numAletorio
  And set reqBody.nombre = "Abrigo de seda"
  And set reqBody.precio = 3500
  And set reqBody.email = "prueba@gmail.com"
  And request reqBody
  When method post
  Then status 201
  And match response[*].id == numAletorio
  And match response[*].nombre == "Abrigo de seda"

Scenario: Crear y consultar producto
  Given path pathProducto
  And def reqBody = read ('data/postProductoParametrizado.json')
  And set reqBody.id = numAletorio
  And set reqBody.nombre = "Blusa"
  And set reqBody.precio = 200
  And set reqBody.email = "prueba@gmail.com"
  And request reqBody
  When method post
  Then status 201
  * print 'response de ejecucion' , response
  And match response.id == numAletorio

  # espera en karate dsl

  * eval java.lang.Thread.sleep (1000)

  Given path pathConsultarProducto
  * param id = numAletorio
  When method get
  Then status 200
  * print 'imprimir el response de la consulta' , response
  





