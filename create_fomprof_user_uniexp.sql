-- -----------------------------------------------------------------------------
--                 UNIMARKET EASYCONNECT 4.5.1
-- -----------------------------------------------------------------------------
-- Script Name : create_fomprof_users.sql
-- Date        : 10/29/2023 
-- -----------------------------------------------------------------------------
-- Description : Use this script to create the optional Oracle users that 
--               correspond to entries in FIMSMGR.FOBPROF table. 
--               (Finance user profile validation table).  These users are to
--               be used by the EasyConnect(r) interface modules to build   
--               Purchase Orders, Invoices, Journal Entries and Expense 
--               Expense Invoices. The users will not be used to log into  
--               Banner and only referenced by the Unimaket Interface Modules.
-- -----------------------------------------------------------------------------
-- To Do       :
--               1 - Replace [password] with a password value.
--               2 - Update the TABLESPACE values with appropriate tablespaces.
--               3 - If re-running this script to rebuild the users, uncomment 
--                   the DROP USER statements.
-- -----------------------------------------------------------------------------

--DROP USER UNIEXP CASCADE;
CREATE USER UNIEXP
  IDENTIFIED BY [password]
  DEFAULT TABLESPACE [USERS]
  TEMPORARY TABLESPACE [TEMP]
  PROFILE DEFAULT
  ACCOUNT LOCK;

