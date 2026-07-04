Feature: US-15 Protección de la información de los operarios

    Scenario: Almacenar información confidencial
        Given que el supervisor registra los datos de un operario
        When el sistema guarda la información
        Then los datos sensibles permanecen cifrados

    Scenario: Consultar información protegida
        Given que un usuario autorizado accede a la ficha del operario
        When consulta la información registrada
        Then el sistema muestra únicamente la información permitida
        And mantiene protegidos los datos confidenciales

    Examples:
        | Dato                   | Resultado esperado    |
        |------------------------|-----------------------|
        | Contraseña             | Información cifrada   |
        | PIN                    | Información cifrada   |
        | Contacto de emergencia | Información protegida |