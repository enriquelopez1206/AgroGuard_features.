Feature: US-27 Consulta del historial de incidentes

    Scenario: Consultar el historial de incidentes
        Given que existen incidentes registrados
        When el supervisor consulta el historial
        Then el sistema muestra todos los incidentes almacenados

    Scenario: Buscar un incidente específico
        Given que existen múltiples incidentes registrados
        When el supervisor realiza una búsqueda
        Then el sistema muestra únicamente los resultados coincidentes

    Examples:
        | Criterio de búsqueda  | Resultado esperado      |
        |-----------------------|-------------------------|
        | Fecha                 | Incidentes encontrados  |
        | Operario              | Incidentes encontrados  |
        | Tipo                  | Incidentes encontrados  |