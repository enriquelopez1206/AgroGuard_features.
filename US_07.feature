Feature: US-07 Seguimiento de incidentes

    Scenario: Consultar el estado de un incidente
        Given que existen incidentes registrados
        When el supervisor accede al módulo de seguimiento
        Then el sistema muestra el estado actualizado de cada incidente

    Scenario: Actualizar el estado de un incidente
        Given que un incidente se encuentra en revisión
        When el supervisor cambia su estado
        Then el sistema guarda la actualización
        And refleja el nuevo estado en la plataforma

    Examples:
        | Estado inicial | Estado actualizado |
        |----------------|--------------------|
        | Pendiente      | En revisión        |
        | En revisión    | Cerrado            |
        | Pendiente      | Cerrado            |