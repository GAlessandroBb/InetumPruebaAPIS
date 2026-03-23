Feature: Create user

  Background:
    * url 'https://serverest.dev'
    * def userUtils = call read('classpath:examples/utils.js')

  @createUser
  Scenario: Create a new User
  * def newUserInfo = userUtils.buildUser('Gabriel Besada', 'gabito')

  Given path '/usuarios'
  And request newUserInfo
  When method post
  Then status 201

  * def userId = response._id
  * def result = { userId: '#(userId)' }
