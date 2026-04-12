# Proyecto-Banco-de-Agricultura-Salvadoreño

## Diagrama de la Base de Datos

Sistema bancario con 8 tablas relacionales que gestionan usuarios, roles, sucursales, cuentas bancarias, transacciones, préstamos y solicitudes de personal. La tabla `usuario` es central y se relaciona con múltiples entidades: empleados trabajan en sucursales, clientes poseen cuentas bancarias, ejecutan transacciones y solicitan préstamos que son procesados por cajeros y aprobados por gerentes.

```mermaid
erDiagram
    rol {
        int id_rol PK
        varchar nombre_rol UK
    }
    
    sucursal {
        int id_sucursal PK
        varchar nombre
        varchar ubicacion
    }
    
    usuario {
        int id_usuario PK
        varchar dui UK
        varchar nombre
        varchar apellido
        varchar email UK
        varchar password
        decimal salario
        int id_rol FK
    }
    
    empleados {
        int id_empleado PK
        int id_usuario FK
        int id_sucursal FK
        boolean estado
    }
    
    cuentas_bancarias {
        varchar numero_cuenta PK
        int id_usuario_cliente FK
        decimal saldo
        datetime fecha_apertura
    }
    
    transacciones {
        int id_transaccion PK
        decimal monto
        varchar tipo
        varchar cuenta_origen
        varchar cuenta_destino
        int id_usuario_ejecutor FK
        decimal comision_dependiente
        timestamp fecha_transaccion
    }
    
    prestamos {
        int id_prestamo PK
        int id_cliente FK
        int id_cajero FK
        int id_gerente_sucursal FK
        decimal monto_solicitado
        decimal tasa_interes
        int plazo_anios
        decimal cuota_mensual
        varchar estado
    }
    
    solicitudes_personal {
        int id_solicitud PK
        int id_gerente_sucursal FK
        varchar nombre_candidato
        varchar dui_candidato
        int id_rol_propuesto FK
        int id_sucursal_destino FK
        varchar estado
    }
    
    rol ||--o{ usuario : "id_rol"
    usuario ||--o{ empleados : "id_usuario"
    sucursal ||--o{ empleados : "id_sucursal"
    usuario ||--o{ cuentas_bancarias : "id_usuario_cliente"
    usuario ||--o{ transacciones : "id_usuario_ejecutor"
    usuario ||--o{ prestamos : "id_cliente"
    usuario ||--o{ prestamos : "id_cajero"
    usuario ||--o{ prestamos : "id_gerente_sucursal"
    usuario ||--o{ solicitudes_personal : "id_gerente_sucursal"
    rol ||--o{ solicitudes_personal : "id_rol_propuesto"
    sucursal ||--o{ solicitudes_personal : "id_sucursal_destino"
```