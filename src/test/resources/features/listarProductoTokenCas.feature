Feature: Gestionar productos llamando a token cas

  Background:

   # * configure ssl = false
    * url baseUrl
   # * def id = '&client_id=' + token_client_id
   # * print id
   # * def secret = '&client_secret=' + token_client_secret'
   # * print secret
   # * def scope = '&scope=' + token_scope
   # * print scope
   # * def urlGet = urltoken + id + secret + scope
   # * def result = karate.exec('curl -k' + urlGet)
   # * def access_token = 'Bearer ' + Karate.extract(result, ' "access_token": "([^"]*)"',1)

    Scenario: listar productos utilizando en la cabecera token cas
      Given path pathProducto
      * def headers = read('data/headers.json')
      When method get
      Then status 200






