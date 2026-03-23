Feature: Users

  Background:
    * url 'https://serverest.dev'



  Scenario: Create a the same user
    * def newUserInfo =
  """
      {
        "nome": "Gabriel Besada",
        "email": "galessandro@gmail.com",
        "password": "tester",
        "administrador": "true"
      }
   """
    Given path '/usuarios'
    And request newUserInfo
    When method post
    Then status 400



  Scenario: Search user by ID - negative
    Given path '/usuarios', 123
    When method get
    Then status 400
