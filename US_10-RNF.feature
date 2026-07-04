Feature: US-10 Disponibilidad del contenido de capacitación

    Scenario: Acceder al material de capacitación
        Given que el trabajador inicia sesión en AgroGuard
        When accede al módulo de capacitación
        Then el sistema muestra correctamente el contenido disponible

    Scenario: Consultar recomendaciones preventivas
        Given que el trabajador abre una guía de seguridad
        When selecciona una recomendación
        Then el sistema presenta la información completa sin errores

    Examples:
    | Acción                    | Resultado esperado     |
    |---------------------------|------------------------|
    | Abrir curso               | Contenido disponible   |
    | Abrir guía                | Información mostrada   |
    | Consultar recomendaciones | Información disponible |