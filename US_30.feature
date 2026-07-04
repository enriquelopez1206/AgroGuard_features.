Feature: US-30 Exportación de reportes de incidentes

    Scenario: Exportar un reporte en formato PDF
        Given que el supervisor genera un reporte
        When selecciona la opción "Exportar PDF"
        Then el sistema descarga el archivo PDF correctamente

    Scenario: Exportar un reporte en formato Excel
        Given que el supervisor genera un reporte
        When selecciona la opción "Exportar Excel"
        Then el sistema descarga el archivo Excel correctamente

    Examples: 
        | Formato  | Resultado esperado      |
        |----------|-------------------------|
        | PDF      | Archivo descargado      |
        | Excel    | Archivo descargado      |