Feature: US-25 Disponibilidad del sistema de monitoreo IoT

    Scenario: Monitorear el estado de los dispositivos
        Given que los dispositivos IoT se encuentran operativos
        When el supervisor consulta su estado
        Then el sistema muestra la disponibilidad de cada dispositivo

    Scenario: Detectar una falla en un dispositivo
        Given que uno de los sensores deja de transmitir información
        When el sistema verifica su estado
        Then identifica el dispositivo como inactivo
        And notifica al supervisor para su revisión

    Examples:
        | Estado del dispositivo | Resultado esperado   |
        |------------------------|----------------------|
        | Operativo              | Disponible           |
        | En mantenimiento       | Advertencia mostrada |
        | Sin conexión           | Dispositivo inactivo |