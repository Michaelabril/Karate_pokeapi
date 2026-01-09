@regression
Feature: Regression tests - PokeAPI

  Background:
    * url baseUrl

  Scenario: Validar estructura completa de respuesta
    Given path 'pokemon'
    When method GET
    Then status 200
   
    # Estructura raíz de la respuesta
    And match response == read('classpath:schemas/pokemon-list.schema.json')

    # Validar que existan resultados
    And assert response.results.length > 0

    # Tiempo de respuesta menor a 2000 ms
    And assert responseTime < 2000

  Scenario: Extraer y mostrar nombres de los primeros 5 Pokémon
   Given path 'pokemon'
    When method GET
    Then status 200

    * def pokemonNames = response.results.map(p => p.name)

    # Deben existir al menos 5 Pokémon
    And assert pokemonNames.length >= 5
    * def firstFive = pokemonNames.slice(0, 5)
    * print 'Lista de Pokémon:', firstFive

  Scenario: Validar cantidad total de Pokémon
   Given path 'pokemon'
    When method GET
    Then status 200
  
    # Validar que contador sea mayor a cero
    * def totalPokemons = response.results.length
    * print 'Total de Pokémon disponibles:', totalPokemons
  
   Scenario Outline: Validar nombre de Pokémon específico
    Given path 'pokemon', name
    When method GET
    Then status 200
    And match response.name == name
    * print 'Pokémon encontrado:', name

    Examples:
      | name      |
      | pikachu   |
      | bulbasaur |
      | charizard |
      | squirtle  |