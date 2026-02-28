-- Español
/*
=====================================================================
DOCUMENTACIÓN DEL PROYECTO
=====================================================================

NOMBRE DEL PROYECTO:
Base de Datos de la ABC Company

AUTOR:
Gabriel

PROPÓSITO DE ESTE SCRIPT:
Este script SQL crea una estructura de base de datos relacional para una
empresa tecnológica ficticia. El sistema modela clientes, países y centros
de datos, y demuestra integridad referencial y operaciones avanzadas con JOIN.

Este proyecto está diseñado para:
- Aprendizaje académico
- Práctica de SQL (DDL + DML + JOINs)
- Comprender relaciones con claves foráneas
- Demostrar consultas con múltiples JOIN
- Uso en portafolio

=====================================================================
RESUMEN DEL DISEÑO DE LA BASE DE DATOS
=====================================================================

NOMBRE DE LA BASE DE DATOS:
abc_company

TIPO DE ARQUITECTURA:
Base de Datos Relacional (MySQL)

RELACIONES ENTRE TABLAS:

Country (1) -------- (N) Customer
Country (1) -------- (N) DataCenter

Significado:
• Un país puede tener muchos clientes.
• Un país puede tener muchos centros de datos.
• Todo cliente DEBE pertenecer a un país.
• Todo centro de datos DEBE pertenecer a un país.

=====================================================================
DESCRIPCIÓN DE TABLAS
=====================================================================

1) Country
-----------
Propósito:
Almacena información a nivel de país.

Campos:
- country_code: Clave primaria (Auto Incremental)
- country_name: Nombre oficial del país
- phone_code: Código telefónico internacional

Notas:
Actúa como tabla padre para garantizar la integridad referencial.


2) Customer
------------
Propósito:
Almacena toda la información personal y de contacto de los clientes.

Campos:
- customer_id: Clave primaria (Auto Incremental)
- country_code: Clave foránea que referencia a Country
- customer_firstName: Nombre del cliente
- customer_lastName: Apellido del cliente
- customer_phone: Número de contacto
- customer_email: Correo electrónico

Restricciones:
- No puede existir sin un país válido.
- Aplica integridad referencial.


3) DataCenter
--------------
Propósito:
Almacena las ubicaciones de los centros de datos de la empresa.

Campos:
- dataCenter_id: Clave primaria (Auto Incremental)
- country_code: Clave foránea que referencia a Country
- dataCenter_name: Identificador del centro de datos

Lógica de negocio:
Cada centro de datos está físicamente ubicado en un país específico.


=====================================================================
SECCIÓN DE INSERCIÓN DE DATOS
=====================================================================

Esta sección llena la base de datos con datos de ejemplo.

Países:
Se insertan 13 países con sus respectivos códigos telefónicos internacionales.

Clientes:
8 clientes distribuidos en múltiples países.
Demuestra:
- Múltiples clientes en un mismo país
- Países sin clientes
- Consistencia de datos con claves foráneas

Centros de Datos:
5 centros de datos ubicados en países seleccionados.
Demuestra:
- Países con múltiples centros de datos
- Países sin centros de datos


=====================================================================
SECCIÓN DE CONSULTA – DEMOSTRACIÓN DE MÚLTIPLES JOIN
=====================================================================

Objetivo de la consulta:
Demostrar consultas relacionales complejas utilizando:

• INNER JOIN
• LEFT JOIN
• SELF JOIN
• Múltiples referencias a la misma tabla
• Uso de alias en tablas
• Cláusula ORDER BY

LÓGICA DE LOS JOIN EXPLICADA:

1) INNER JOIN Customer → Country
   Garantiza que cada registro devuelto pertenezca a un país válido.

2) LEFT JOIN Country → DataCenter
   Incluye clientes incluso si su país no tiene centro de datos.

3) LEFT JOIN DataCenter → Country (alias p2)
   Confirma el país asociado al centro de datos.

4) INNER JOIN adicional a Country (alias p3)
   Demuestra múltiples referencias a la misma tabla padre.

5) LEFT JOIN adicional a Country (alias p4)
   Refuerza la capacidad de referenciar múltiples veces la misma tabla.

6) SELF JOIN en Customer (alias c2)
   Obtiene otros clientes del mismo país.
   La condición excluye el mismo cliente (c.customer_id <> c2.customer_id).

ORDER BY:
Resultados ordenados por:
- Nombre del país (ascendente)
- Apellido del cliente (ascendente)

=====================================================================
CONCEPTOS TÉCNICOS DEMOSTRADOS
=====================================================================

-Creación de base de datos (CREATE DATABASE)
-Creación de tablas (CREATE TABLE)
-Claves primarias
-Claves foráneas
-Integridad referencial
-Inserción de datos (INSERT INTO)
-INNER JOIN
-LEFT JOIN
-SELF JOIN
-Uso de alias en tablas
-Ordenamiento con ORDER BY
-Modelado relacional

=====================================================================
VALOR EDUCATIVO
=====================================================================

Este script es ideal para:
- Practicar fundamentos de SQL
- Comprender el diseño de esquemas relacionales
- Prepararse para exámenes de bases de datos
- Demostrar dominio de SQL en entrevistas
- Ejercicios de modelado de sistemas backend

=====================================================================
FIN DE LA DOCUMENTACIÓN
=====================================================================
*/









-- English
/*
=====================================================================
PROJECT DOCUMENTATION
=====================================================================

PROJECT NAME:
ABC Company Database

AUTHOR:
Gabriel

PURPOSE OF THIS SCRIPT:
This SQL script creates a relational database structure for a fictional
technology company. The system models customers, countries, and data centers,
and demonstrates relational integrity and advanced JOIN operations.

This project is designed for:
- Academic learning
- SQL practice (DDL + DML + JOINs)
- Understanding foreign key relationships
- Demonstrating multi-join queries
- Portfolio purposes

=====================================================================
DATABASE DESIGN OVERVIEW
=====================================================================

DATABASE NAME:
abc_company

ARCHITECTURE TYPE:
Relational Database (MySQL)

TABLE RELATIONSHIPS:

Country (1) -------- (N) Customer
Country (1) -------- (N) DataCenter

Meaning:
• One country can have many customers.
• One country can have many data centers.
• Every customer MUST belong to a country.
• Every data center MUST belong to a country.

=====================================================================
TABLE DESCRIPTIONS
=====================================================================

1) Country
-----------
Purpose:
Stores country-level information.

Fields:
- country_code: Primary Key (Auto Increment)
- country_name: Official country name
- phone_code: International dialing code

Notes:
Acts as a parent table for referential integrity.


2) Customer
------------
Purpose:
Stores all customer personal and contact information.

Fields:
- customer_id: Primary Key (Auto Increment)
- country_code: Foreign Key referencing Country
- customer_firstName: Customer first name
- customer_lastName: Customer last name
- customer_phone: Contact number
- customer_email: Email address

Constraints:
- Cannot exist without a valid country.
- Enforces referential integrity.


3) DataCenter
--------------
Purpose:
Stores company data center locations.

Fields:
- dataCenter_id: Primary Key (Auto Increment)
- country_code: Foreign Key referencing Country
- dataCenter_name: Data center name identifier

Business Logic:
Each data center is physically located in a specific country.


=====================================================================
DATA INSERTION SECTION
=====================================================================

This section populates the database with sample data.

Countries:
13 countries inserted with their respective international phone codes.

Customers:
8 customers distributed across multiple countries.
Demonstrates:
- Multiple customers in same country
- Country with no customers
- Data consistency with foreign keys

Data Centers:
5 data centers located in selected countries.
Demonstrates:
- Countries with multiple data centers
- Countries without data centers


=====================================================================
QUERY SECTION – MULTIPLE JOIN DEMONSTRATION
=====================================================================

Objective of the query:
To demonstrate complex relational querying using:

• INNER JOIN
• LEFT JOIN
• Self JOIN
• Multiple references to the same table
• Table aliasing
• ORDER BY clause

JOIN LOGIC EXPLAINED:

1) INNER JOIN Customer → Country
   Ensures every returned row belongs to a valid country.

2) LEFT JOIN Country → DataCenter
   Includes customers even if their country has no data center.

3) LEFT JOIN DataCenter → Country (alias p2)
   Confirms the country associated with the data center.

4) Additional INNER JOIN to Country (alias p3)
   Demonstrates multiple references to the same parent table.

5) Additional LEFT JOIN to Country (alias p4)
   Further reinforces multi-table referencing capability.

6) SELF JOIN on Customer (alias c2)
   Retrieves other customers from the same country.
   Condition excludes the same customer (c.customer_id <> c2.customer_id).

ORDER BY:
Results sorted by:
- Country name (ascending)
- Customer last name (ascending)

=====================================================================
TECHNICAL CONCEPTS DEMONSTRATED
=====================================================================

-Database creation (CREATE DATABASE)
-Table creation (CREATE TABLE)
-Primary keys
-Foreign keys
-Referential integrity
-Data insertion (INSERT INTO)
-INNER JOIN
-LEFT JOIN
-SELF JOIN
-Table aliasing
-ORDER BY sorting
-Relational modeling

=====================================================================
EDUCATIONAL VALUE
=====================================================================

This script is ideal for:
- Practicing SQL fundamentals
- Understanding relational schema design
- Preparing for database exams
- Demonstrating SQL proficiency in interviews
- Backend system modeling exercises

=====================================================================
END OF DOCUMENTATION
=====================================================================
*/