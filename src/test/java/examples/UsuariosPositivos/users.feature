Feature: Users

  Background:
    * url 'https://serverest.dev'
    * def userUtils = call read('classpath:examples/utils.js')
    * def userData = call read('createUser.feature@createUser')
    * def userId = userData.userId


  Scenario: Getting the list of users
    Given path '/usuarios'
    When method get
    Then status 200


  Scenario: Search user by ID
    Given path '/usuarios', userId
    When method get
    Then status 200
    And match response._id == userId

  Scenario: Update User
    * def updatedUserInfo = userUtils.buildUpdatedUser('Gabriel Besada', 'gabitoNew')
    Given path '/usuarios', userId
    And request updatedUserInfo
    When method put
    Then status 200

  Scenario: Deleting User
    Given path '/usuarios', userId
    When method delete
    Then status 200