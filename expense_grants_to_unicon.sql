-- -----------------------------------------------------------------------------
--                 UNIMARKET EASYCONNECT 4.5.1
-- -----------------------------------------------------------------------------
-- Script Name : EXPENSE_GRANTS_TO_UNICON.sql
-- Date        : 10/25/2024 
-- -----------------------------------------------------------------------------
-- Description : Script to grant UNICON to FISHRS (UNIMARKET) tables 
--               for workato.
-- -----------------------------------------------------------------------------
-- To Do       : Run script under a user with privilege's to grant the
--               privledges to the objects below. Can run in FISHRS.
-- -----------------------------------------------------------------------------
GRANT SELECT, INSERT, DELETE ON fishrs.fzrgura TO unicon;
GRANT EXECUTE ON fishrs.fzkeprc_ex TO unicon;