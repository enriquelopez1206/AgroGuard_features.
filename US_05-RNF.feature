Feature: US-05 Precisión de las lecturas térmicas

    Scenario: Registrar una lectura dentro del margen de precisión
        Given que el sensor IoT realiza una medición de temperatura
        When la desviación es menor o igual a ±0.5 °C
        Then el sistema acepta la lectura
        And la almacena para su procesamiento

    Scenario: Detectar una lectura fuera del margen permitido
        Given que el sensor IoT realiza una medición de temperatura
        When la desviación supera ±0.5 °C
        Then el sistema identifica la anomalía
        And marca el sensor para mantenimiento

    Examples:
        | Desviación  | Resultado esperado                |
        |-------------|-----------------------------------|
        | 0.2 °C      | Lectura aceptada                  |
        | 0.5 °C      | Lectura aceptada                  |
        | 0.8 °C      | Sensor marcado para mantenimiento |