@smoke
Feature: Obtener lista de Pokémon

  Background:
   * url baseUrl

  Scenario: Validar la respuesta de la lista de Pokémon
    Given path 'pokemon'
    When method GET
    Then status 200
    And assert responseTime < 2000

    # Estructura de cada Pokémon en results
    And match each response.results ==
    """
    {
      name: '#string',
      url: '#string'
    }
    """
  
  Scenario: muestre los nombres de los primeros 3 Pokémon
    Given path 'pokemon'
    When method GET
    Then status 200

    * def pokemonNames = response.results.map(p => p.name)

    # Deben existir al menos 3 Pokémon
    And assert pokemonNames.length >= 3
    * def firstThree = pokemonNames.slice(0, 3)
    * print 'Nombres de los primeros 3 Pokémon:', firstThree