Feature: US-28 Activación del modo de alto contraste

    Scenario: Activar el modo de alto contraste
        Given que el operario se encuentra en la pantalla de configuración
        When activa la opción de alto contraste
        Then la interfaz cambia a un esquema de colores de alto contraste
        And mejora la legibilidad de los elementos visuales

    Scenario: Desactivar el modo de alto contraste
        Given que el modo de alto contraste se encuentra activado
        When el operario desactiva la opción
        Then la interfaz vuelve a su apariencia predeterminada

    Examples:
        | Estado seleccionado | Resultado esperado                         |
        |----------------------|-------------------------------------------|
        | Activado             | Interfaz con alto contraste               |
        | Desactivado          | Interfaz con apariencia predeterminada    |