Feature: Método Put para atualizar usuarios

  Background:
#    * url 'https://serverest.dev'
    * url url

  Scenario: Atualizar usuário com sucesso
    * def id = call read('PutUsuarios.feature@cadastrar')

    * def now = function() { return java.lang.System.currentTimeMillis() }
    * def email = 'teste'+now()+'@qa.com.br'

    * def body =
      """
     {
      "nome": "Fulano SR 001",
      "email": #(email),
      "password": "pass001",
      "administrador": "true"
     }
    """
    Given path '/usuarios/'+id.response._id
    And request body
    When method Put
    Then status 200
    And match response.message == "Registro alterado com sucesso"

  @ignore
  @cadastrar # Aqui temos uma pré condição para o teste de Delete ocorrer
  Scenario: Cadastrar para deletar
    * def now = function() { return java.lang.System.currentTimeMillis() }
    * def email = 'teste'+now()+'@qa.com.br'
    * def body =
      """
     {
      "nome": "Fulano SR 001",
      "email": #(email),
      "password": "pass001",
      "administrador": "true"
     }
    """
    Given path '/usuarios',
    And request body
    When method Post
    Then status 201
#      * def usuarioId = response._id

