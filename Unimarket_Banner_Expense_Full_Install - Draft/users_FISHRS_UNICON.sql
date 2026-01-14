-- -----------------------------------------------------------------------------
--                 UNIMARKET EASYCONNECT 4.5.1
-- -----------------------------------------------------------------------------
-- Script Name : users_FISHRS_UNICON.sql
-- Date        : 11/24/2023 
-- -----------------------------------------------------------------------------
-- Description : Use this script to create the main Oracle schemas and Roles for 
--                        EasyConnect(r) interface.
--               FISHRS - The schema that contains the EasyConnect(r) tables,
--                        views and interface packages that execute Banner 
--                        API's and update Banner tables.
--               UNICON - This schema is used by "the connector" will live and 
--                        between the Banner instances and the outside world.
--                        It calls package FZKEPRC in the FISHRS schema which
--                        will excecute the Unimarket interface packages.
--               correspond to entries in FIMSMGR.FOBPROF table. 
--               (Finance user profile validation table).  These users are to
--               be used by the EasyConnect(r) interface modules to build   
--               Purchase Orders, Invoices, Journal Entries and Expense 
--               Expense Invoices. The users will not be used to log into  
--               Banner and only referenced by the Unimaket Interface Modules.
-- -----------------------------------------------------------------------------
-- To Do       : Alter and run script under a user with privilege's to create 
--               schemas, etc. within the Banner environment. 
--               1 - Uncomment and modity tablespace statment to add a new 
--                   tablespace for the FISHRS schema, if required.
--               2 - Replace <password> with a password value.
--               3 - Update the TABLESPACE clauses with appropriate tablespaces
--                   for your environment.
--               4 - Update the PROFILE clauses with any integration profile 
--                   required or remove the clauses.
--               5 - Update grant to FISHRS with approriate roles for schema 
--                   owner.
--               6 - If re-running this script to rebuild the users, uncomment 
--                   the DROP USER statements.
-- -----------------------------------------------------------------------------
--CREATE TABLESPACE fishrs_data 
--DATAFILE '/u02/oradata/&SID/fishrs01.dbf' SIZE 1G AUTOEXTEND ON NEXT 10M MAXSIZE 2G;
--
--
CREATE USER fishrs
  IDENTIFIED BY <password>                -- change
  DEFAULT TABLESPACE <fishrs tablespace>  -- change
  TEMPORARY TABLESPACE <temp tablespace>  -- change
  PROFILE <security integration profile>  -- change (add any profiles or delete line)
  ACCOUNT UNLOCK;  
--  
ALTER USER fishrs QUOTA UNLIMITED ON <fishrs tablespace>;  -- change
--  
  GRANT CREATE SESSION TO FISHRS;
  -- System Privileges for FISHRS 
  GRANT UNLIMITED TABLESPACE TO FISHRS;
  GRANT EXEMPT ACCESS POLICY TO FISHRS;
  GRANT CREATE TRIGGER TO FISHRS;
  GRANT CREATE SEQUENCE TO FISHRS;
  GRANT CREATE TABLE TO FISHRS;
  GRANT CREATE PROCEDURE TO FISHRS;
  GRANT CREATE SESSION TO FISHRS;
  GRANT DROP PUBLIC SYNONYM TO FISHRS;
  GRANT CREATE PUBLIC SYNONYM TO FISHRS;
  GRANT CREATE VIEW TO FISHRS;
-- ADD ANY ADDITIONAL BANNER ROLES FOR FISHRS HERE
--
ALTER USER fishrs DEFAULT ROLE ALL;
--
CREATE USER unicon
  IDENTIFIED BY  <password>                -- change
  DEFAULT TABLESPACE <fishrs tablespace>   -- change
  TEMPORARY TABLESPACE <temp tablespace>   -- change
  PROFILE <security integration profile>  -- change (add any profiles or delete line)
  ACCOUNT UNLOCK;  
--    
  ALTER USER unicon QUOTA UNLIMITED ON  <fishrs tablespace>;  -- change
--
GRANT CREATE SESSION TO UNICON;
CREATE ROLE unicon_role;
GRANT unicon_role TO unicon;
ALTER USER unicon DEFAULT ROLE ALL;
/* roles */
CREATE ROLE fishrs_query;
CREATE ROLE fishrs_update;

