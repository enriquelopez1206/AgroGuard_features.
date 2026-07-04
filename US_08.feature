Feature: US-08 Generación de reportes de incidentes

    Scenario: Generar un reporte de incidentes
        Given que existen incidentes registrados
        When el supervisor solicita un reporte
        Then el sistema genera el reporte correspondiente

    Scenario: Filtrar incidentes antes de generar el reporte
        Given que el supervisor selecciona filtros de búsqueda
        When genera el reporte
        Then el sistema muestra únicamente los incidentes filtrados

    Examples:
        | Filtro aplicado | Resultado esperado          |
        |-----------------|-----------------------------|
        | Fecha           | Reporte por fecha           |
        | Tipo            | Reporte por tipo            |
        | Estado          | Reporte por estado          |