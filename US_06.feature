Feature: US-06 Registro de incidentes de seguridad

    Scenario: Registrar un incidente correctamente
        Given que el operario accede al módulo de registro de incidentes
        And completa toda la información requerida
        When selecciona la opción "Registrar incidente"
        Then el sistema almacena el incidente correctamente
        And muestra un mensaje de confirmación

    Scenario: Registrar un incidente con evidencia fotográfica
        Given que el operario completa el formulario del incidente
        And adjunta una fotografía como evidencia
        When envía el registro
        Then el sistema guarda el incidente junto con la evidencia
        And confirma el registro exitoso

    Examples:
        | Tipo de incidente | Evidencia | Resultado esperado       |
        |-------------------|-----------|--------------------------|
        | Intoxicación      | Sí        | Incidente registrado     |
        | Derrame químico   | Sí        | Incidente registrado     |
        | Accidente leve    | No        | Incidente registrado     |