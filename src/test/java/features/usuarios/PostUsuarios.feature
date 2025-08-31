Feature: Método Post para cadastrar usuarios

  Background:
#    * url 'https://serverest.dev'
    * url url

  Scenario: Cadastrar usuário com sucesso (body no corpo do teste)
    * def now = function() { return java.lang.System.currentTimeMillis() }
    * def email = 'teste'+now()+'@qa.com.br'

    * def body =
    """
     {
      "nome": "Fulano 001",
      "email": #(email),
      "password": "pass001",
      "administrador": "true"
     }
    """
    Given path '/usuarios',
    And request body
    When method Post
    Then status 201
    And match response.message == "Cadastro realizado com sucesso"

  Scenario: Cadastrar usuário com sucesso (body no arquivo)
    * def now = function() { return java.lang.System.currentTimeMillis() }

    * def body = read('classpath:/json/usuario.json')
    * set body.nome = 'Maria'
    * set body.email = 'maria'+now()+'@qa.com'
    * set body.password = 'pass123'
    * set body.administrador = 'false'

    Given path '/usuarios',
    And request body
    When method Post
    Then status 201
    And match response.message == "Cadastro realizado com sucesso"

