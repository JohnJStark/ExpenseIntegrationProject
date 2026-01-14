-- -----------------------------------------------------------------------------
--                 UNIMARKET EASYCONNECT 4.5
-- -----------------------------------------------------------------------------
-- [ INSTITUTION ]
-- -----------------------------------------------------------------------------
-- Script Name : EZ_Install_Expense.sql
-- Date        : 12/11/2025
-- -----------------------------------------------------------------------------
-- Description : Main Script for Expense Integration Code 
-- -----------------------------------------------------------------------------
-- To Do       : 1. Review "$Expense Integration Install Run List.txt"
--                  Checklist.
--               2. Run script under a user with privileges for Grants, 
--                  fishrs schema.  
-- -----------------------------------------------------------------------------
set echo off
set appinfo on
set verify off
set heading off
column script_name new_value scriptname
column logfile_name new_value logfilename
set termout off
set linesize 150
-- fetch name of the currently running SQL*plus script 
select regexp_replace(sys_context('userenv','module'),'^\d*@ *') as script_name from dual;
 -- change suffix from .sql to .log and use as name for the log
select replace('&scriptname.','.sql','_')||TO_CHAR(SYSDATE, 'YYYY-MM-DD_HHMISS')||'.log' as logfile_name from dual;
-- start the log
spool &logfilename
set termout on
SELECT '* * * S T A R T - '||UPPER('&scriptname') || ' ' || TO_CHAR(SYSDATE, 'MM/DD/YYYY HH:MI:SS')||' USER('||user||') * * *' FROM DUAL;
/*  grant FISHRS access to Banner objects */
prompt GRANTS_FISHRS_EXPENSES.sql ======================================
@GRANTS_FISHRS_EXPENSES.sql
/* create table  */
prompt CREATE_FZRGURA.SQL ==============================================
@create_fzrgura.sql
/* create view */
prompt CREATE_FZRUEXV_VIEW_WITH_GRANTS.SQL =============================
@create_fzruexv_view_with_grants.sql
/* package */
prompt FZKEPRC_EX_PKS.SQL ==============================================
@fzkeprc_ex_pks.sql
prompt FZKEPRC_EX_PKB.SQL ==============================================
@fzkeprc_ex_pkb.sql
/* Grants for Workato  */
prompt EXPENSE_GRANTS_TO_UNICON.SQL ====================================
@expense_grants_to_unicon.sql
SELECT '* * * E N D E D - ' || TO_CHAR(SYSDATE, 'MM/DD/YYYY HH:MI:SS')|| ' * * *' FROM DUAL;
spool off
EXIT;