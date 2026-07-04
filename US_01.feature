Feature: US-01 Visualización de niveles de toxicidad en tiempo real

    Scenario: Mostrar el nivel de toxicidad en un rango seguro
        Given que el operario tiene abierta la aplicación móvil AgroGuard
        And el sensor IoT transmite una lectura estable de toxicidad
        When el sistema recibe la información del sensor
        Then la aplicación muestra el valor de toxicidad en ppm
        And el indicador semafórico aparece en color verde
        And la información se visualiza en menos de 3 segundos

    Scenario: Detectar un nivel crítico de toxicidad
        Given que el operario tiene abierta la aplicación móvil AgroGuard
        And el sensor IoT registra una toxicidad superior a 250 ppm
        When el sistema procesa la telemetría recibida
        Then el indicador cambia al color rojo
        And la aplicación activa una vibración
        And reproduce una alerta sonora

    Examples:
        | Nivel de toxicidad (ppm)  | Color esperado | Vibración | Alerta sonora |
        |---------------------------|----------------|-----------|---------------|
        | 120                       | Verde          | No        | No            |
        | 180                       | Amarillo       | No        | No            |
        | 260                       | Rojo           | Sí        | Sí            |