Feature: Practice Form - demoqa.com

  Background:
    Given que abro la página del formulario de práctica

  @happyPath
  Scenario: Escenario 1 - Registro exitoso con campos obligatorios
    When ingreso el nombre "Julio" y el apellido "Leyton Cieza"
    And escribo el correo "julio.leyton@example.com"
    And selecciono el género "Masculino"
    And escribo el número de celular "987111222"
    And selecciono el hobby "Sports"
    And escribo la dirección actual "Av. Los Ingenieros 120 - Lima"
    And envío el formulario
    Then debería visualizar el modal de confirmación
    And el título del modal debería ser "Gracias por enviar el formulario"
    And el modal debería contener el nombre "Julio Leyton Cieza"

  Scenario: Escenario 2 - Registro con campos adicionales
    When ingreso el nombre "Julio" y el apellido "Leyton Cieza"
    And escribo el correo "jleyton.cieza@example.com"
    And selecciono el género "Masculino"
    And escribo el número de celular "987333444"
    And selecciono el hobby "Reading"
    And escribo la dirección actual "Jr. Tecnologías Modernas 450 - San Isidro"
    And envío el formulario
    Then debería visualizar el modal de confirmación
    And el título del modal debería ser "Gracias por enviar el formulario"
    And el modal debería contener el nombre "Julio Leyton Cieza"

  Scenario: Escenario 3 - Validación de formulario incompleto
    When ingreso el nombre "" y el apellido ""
    And dejo el correo vacío
    And no selecciono ningún género
    And escribo el número de celular ""
    And no selecciono ningún hobby
    And escribo la dirección actual ""
    And envío el formulario
    Then los campos obligatorios deberían mostrar mensajes de validación
