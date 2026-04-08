# Sistema de Gestión de Ventas "Comercio Ya": Migración a SQL

## 1. Descripción del Proyecto
Este repositorio documenta el diseño, creación y manipulación de una base de datos relacional para la pyme "Comercio Ya". El objetivo principal de este proyecto fue liderar la transición tecnológica de la empresa, migrando su gestión de ventas desde planillas de cálculo tradicionales hacia un sistema robusto y escalable en SQL. 

Aprovechando mi experiencia en gestión administrativa y contable, estructuré este sistema para garantizar la absoluta integridad de la información comercial y facilitar la generación de reportes analíticos mediante consultas estructuradas.

## 2. Arquitectura de la Base de Datos
El entorno de trabajo se configuró utilizando SQLite. Se diseñó un esquema relacional enfocado en reducir la redundancia y asegurar la trazabilidad de cada transacción:
* **Tabla `Clientes`:** Almacena información de contacto y ubicación (nombre, email, teléfono, ciudad).
* **Tabla `Productos`:** Catálogo de inventario que incluye precios y niveles de stock dinámicos.
* **Tabla `Ventas`:** Tabla transaccional vinculada mediante Claves Foráneas (`id_cliente`, `id_producto`) para asegurar que cada registro esté asociado a entidades existentes en el sistema.

## 3. Desarrollo y Consultas SQL (DML, DDL y DQL)
El proyecto demuestra un dominio completo de las operaciones de bases de datos:
* **Creación y Modificación (DDL/DML):** Se gestionó la evolución del esquema añadiendo la columna de inventario (`stock`) a la tabla de productos mediante `ALTER TABLE`. Se implementó la actualización dinámica de existencias tras cada venta (`UPDATE`) y la eliminación segura de productos obsoletos (`DELETE`).
* **Consultas Relacionales (JOIN):** Se generaron reportes unificados cruzando múltiples tablas para responder preguntas de negocio clave, como identificar exactamente quién compró, qué artículo y en qué fecha.
* **Agrupación y Agregación:** Uso de funciones como `SUM` y `COUNT
