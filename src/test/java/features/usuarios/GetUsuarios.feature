# Podemos ter tags na Feature (testa todos os Scenarios) ou nos Scenarios (testa apenas aquele Scenario).
#@smoke
Feature: Método Get para listar usuarios cadastrados

  Background:
#    * url 'https://serverest.dev'
    * url url

  @smoke
  Scenario: Listar usuários cadastrados
    Given path '/usuarios'
    When method Get
    Then status 200

  Scenario: Listar usuários por nome
    Given path '/usuarios'
    And param nome = 'QA'
    When method Get
    Then status 200

  Scenario: Listar usuários por nome e email
    Given path '/usuarios'
    And params {nome: 'QA', email: 'qa@gmail.com'}
    When method Get
    Then status 200

  Scenario: Listar usuários por nome e email validando nome do usuário retornado
    Given path '/usuarios'
    And params {nome: 'QA', email: 'qa@gmail.com'}
    When method Get
    Then status 200
#    And match response.usuarios[0].nome == 'QA'

  Scenario: Listar usuários validar se algum usuario com nome Fulano da Silva
    Given path '/usuarios'
    When method Get
    Then status 200
    And match response.usuarios[*].nome contains 'Fulano da Silva'
    And match response.usuarios[*].email contains 'fulano@qa.com'

    # Este * que está dentro dos [], faz com que a busca percorra o array até encontrar o termo que contains o nome e email informado.

  Scenario: Verificar o conteúdo do response
    Given path '/usuarios'
    When method Get
    Then status 200
    And match response.quantidade != '#null'
    And match response.quantidade == '#number'