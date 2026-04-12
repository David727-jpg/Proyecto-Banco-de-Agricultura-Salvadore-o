# Proyecto-Banco-de-Agricultura-Salvadoreño

## Diagrama de la Base de Datos

Sistema bancario con 8 tablas relacionales que gestionan usuarios, roles, sucursales, cuentas bancarias, transacciones, préstamos y solicitudes de personal. La tabla `usuario` es central y se relaciona con múltiples entidades: empleados trabajan en sucursales, clientes poseen cuentas bancarias, ejecutan transacciones y solicitan préstamos que son procesados por cajeros y aprobados por gerentes.

```mermaid
       +-----------------------+              +-----------------------+
       |          ROL          |              |       SUCURSAL        |
       +-----------------------+              +-----------------------+
       | PK | id_rol           |<----+        | PK | id_sucursal      |<------------+
       |    | nombre_rol       |     |        |    | nombre           |             |
       +----------+------------+     |        |    | ubicacion        |             |
                  |                  |        +----------+------------+             |
                  |                  |                   |                          |
                  v                  |                   |                          |
       +-----------------------+     |                   |       +------------------+----+
       |        USUARIO        |     |                   |       |      EMPLEADOS        |
       +-----------------------+     |                   |       +-----------------------+
       | PK | id_usuario       |<----+                   |       | PK | id_empleado      |
       |    | dui              |     |                   +------>| FK | id_sucursal      |
       |    | nombre           |     |                   +------>| FK | id_usuario       |
       |    | apellido         |     |                   |       |    | estado           |
       |    | email            |     |                   |       +-----------------------+
       |    | password         |     |                   |
       |    | salario          |     |                   |
       | FK | id_rol           |     |                   |
       +-----+---+---+---+-----+     |                   |
             |   |   |   |           |                   |
    +--------+   |   |   +-----------+-------+           |
    |            |   |               |       |           |
    v            |   |               v       |           |
+----------------+---+--+      +-------------+-------+   |   +--------------------------+
|   CUENTAS_BANCARIAS   |      |    TRANSACCIONES    |   |   |   SOLICITUDES_PERSONAL   |
+-----------------------+      +---------------------+   |   +--------------------------+
| PK | numero_cuenta    |      | PK | id_transaccion |   |   | PK | id_solicitud        |
| FK | id_usuario_clie  |      |    | monto          |   +-->| FK | id_sucursal_destino |
|    | saldo            |      |    | tipo           |   +-->| FK | id_gerente_sucursal |
|    | fecha_apertura   |      |    | cuenta_origen  |   +-->| FK | id_rol_propuesto    |
+-----------------------+      |    | cuenta_destino |       |    | nombre_candidato    |
                               | FK | id_usuario_eje |       |    | dui_candidato       |
                               +---------------------+       |    | estado              |
                                                             +--------------------------+
            +---------------------------+
            |         PRESTAMOS         |
            +---------------------------+
            | PK | id_prestamo          |
            | FK | id_cliente           | <--- (Usuario)
            | FK | id_cajero            | <--- (Usuario)
            | FK | id_gerente_sucursal  | <--- (Usuario)
            |    | monto_solicitado     |
            |    | cuota_mensual        |
            |    | estado               |
            +---------------------------+
```