# SAP_ABAP
Projects ABAP Cloud

# ABAP Kurs: S4D430 (+exercises)

![ABAP](https://img.shields.io/badge/language-ABAP-0FAAFF)
![Environment](https://img.shields.io/badge/ADT-Eclipse-2C2255)
![Course](https://img.shields.io/badge/course-S4D430-1F6FEB)
![Status](https://img.shields.io/badge/status-%20done-brightgreen)

My solutions to the exercises of the SAP course **S4D430**, written in
**ABAP Development Tools (Eclipse)** on an **ABAP Cloud** system (SAP BTP ABAP Environment).
The repository is exported from the SAP system with [abapGit](https://abapgit.org/).

---

## Contents

| Package | Description |
|---|---|
| `ZS4D430_05` | Main package: Modellierung in ABAP, Gruppe 05 |
| `Z430FINALTASK05` | Final task (Abschlussaufgabe, due 2.12.2026) |
| `ZPROC_RULES` | Project package |

---

## Exercises

### Dictionary

**Data elements**

| Object | Topic |
|---|---|
| `Z05_ANNUAL_SALARY` | Data element (Übung 2) |
| `Z05_EMPLOYEE_ID` | Data element + domain (Übung 2) |
| `Z05_BIRTH_DATE` | Data element (Übung 3) |
| `Z05_ENTRY_DATE` | Data element (Übung 3) |
| `Z05_DEPARTMENT_ID` | Data element (Übung 4) |
| `Z05_DEPMENT_HEAD` | Department head (Übung 10) |
| `Z05_DEPMENT_ASSISTANT` | Department assistant (Übung 10) |

**Database tables**

| Table | Topic |
|---|---|
| `Z05EMPLOY` | Employees (Übung 3 + 4) |
| `Z05DEPMENT` | Departments (Übung 10) |
| `Z05CURRENCY_EX14` | Currency exercise (Übung 14) |

The package also contains 3 domains, 6 structures and 2 table types.

### Classes

| Class | Topic |
|---|---|
| `ZCL_05_INTRO` | First steps (Übung 1) |
| `ZCL_05_CHECK_AND_FILL` | Checking and filling tables (Übung 3 + 10 + 18) |
| `ZCL_05_STRUCTURE_1` | Structures (Übung 5) |
| `ZCL_05_TABLE_TYPE` | Table types (Übung 6) |
| `ZCL_05_DEPMENT_FILL` | Filling the department table with new departments |
| `ZCL_05_PATH_EXPR` | Path expressions (Übung 12) |
| `ZCL_05_CURR_EX14` | Currency exercise (Übung 14) |
| `ZCL_05_PARAMETER` | Path expressions in ABAP SQL (Übung 15) |

### CDS, access control and authorizations

| Object type | Content |
|---|---|
| Data Definitions (9) | CDS view entities for employees and departments |
| Access Controls (4) | `Z05_DEPMENT_ACCESSCONTROL`, `Z05_DEPMENT_ACONTROL_P`, `Z05_EMPLOYEE_ACCESSCONTROL`, `Z05_EMPLOYEE_ACONTROL_P` (Übung 17) |
| Metadata Extensions (2) | UI annotations for the projection views |
| Authorizations | 1 authorization field, 1 authorization object |
| Identity and Access Management | 1 IAM app, 1 business catalog, IAM app assignments, authorization object extension |

---

## Final task

The package `Z430FINALTASK05` contains the final task of the course (Abschlussaufgabe).
It is built around customers and their orders:

| Object | Description |
|---|---|
| `Z05CUSTOMERS` | Database table for customers (extended with phone and email via an append structure) |
| `Z05CUST_ORDERS` | Database table for customer orders |
| `Z05CUSTOMERS_R` | CDS view entity (basic view) for customers |
| `Z05CUST_ORDERS_R` | CDS view entity for orders, with the parameter `p_custid` and an association to the customers |
| `Z05CUSTOMERS_C` | CDS projection view for customers |
| `Z05CUSTOMERS_EXT` | Metadata extension for the field `City` of `Z05CUSTOMERS_C` |
| Access Control (DCL) | Access control for the postal code |
| Authorization object, IAM app, business catalog | Authorization setup for the postal code check |

---

## How to run

1. Install [ABAP Development Tools](https://tools.eu1.hana.ondemand.com/) for Eclipse and connect to an ABAP Cloud system.
2. Install the abapGit plugin for ADT and link the package `ZS4D430_05` to this repository.
3. Pull the repository and activate all objects.
4. Run a class with **F9**. Classes implement `if_oo_adt_classrun`, and the output appears in the Console.

---

## imnaur

**Nana Imasheva**
