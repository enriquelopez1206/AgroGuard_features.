Feature: US-02 Visualización de la velocidad del viento

    Scenario: Mostrar la velocidad del viento en condiciones estables
        Given que el operario visualiza el dashboard de la aplicación móvil AgroGuard
        And el anemómetro transmite una velocidad estable del viento
        When el sistema recibe la información del sensor
        Then la aplicación muestra la velocidad del viento en km/h
        And la información se actualiza en un máximo de 3 segundos

    Scenario: Detectar ráfagas críticas de viento
        Given que la velocidad del viento supera los 15 km/h
        When la aplicación procesa la nueva medición
        Then el sistema muestra un banner con el mensaje "Viento crítico para la fumigación"
        And alerta al operario para evitar iniciar la fumigación

    Examples:
        | Velocidad (km/h) | Resultado esperado                           |
        |------------------|----------------------------------------------|
        | 8                | Velocidad mostrada normalmente               |
        | 12               | Velocidad mostrada normalmente               |
        | 18               | Banner "Viento crítico para la fumigación"   |