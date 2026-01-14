create or replace
PACKAGE        FISHRS.FZKEPRC_EX IS
/*******************************************************************************

   NAME:       FZKEPRC_EX

   PURPOSE:    This package is Unimarket expenses upload.

               Procedure p_ExpenseDelete 
                           Delete FISHRS.FZRGURA table entries.
               Procedure p_ExpenseValidate 
                           Gets, completes and validates FZRGURA table rows.
               Procedure p_InvoiceExpenses 
                           Creates invoice expenses.

   REVISIONS:
   Ver  Date        Author        Description
   ---  ----------  ------------  ------------------------------------
   1.0  05/14/2013  John Stark    Initial.
   
 

*******************************************************************************/
k_accounting_level            CONSTANT VARCHAR2(1) := 'D';   -- Accounting level: D-Document, C-Commodity   [NEEDS CUSTOMER DATA]
k_default_bank_code           CONSTANT VARCHAR2(2) := '01';  -- [NEEDS CUSTOMER DATA] 
k_login_type                  CONSTANT VARCHAR2(2) := 'E';   -- Unimarket Login Value: E-External (gobtpac), B-Banner ID (spriden). [NEEDS CUSTOMER DATA]
-- InvoiceDetailRequest members ------------------------------------------------
g_timestamp   VARCHAR2(14);
g_pmt_due_date DATE;
cursor g_fzrgura_c (p_bank_code VARCHAR2) 
IS
   SELECT f.*, f.ROWID   
     FROM FISHRS.FZRGURA F
   WHERE f.FZRGURA_LOAD_IND  = 'V'
     AND f.fzrgura_bank_code = NVL(p_bank_code,f.fzrgura_bank_code)
    order by FZRGURA_DOC_CODE, FZRGURA_TRAN_NUMBER;
    
TYPE g_fzrgura_tabtype IS TABLE OF g_fzrgura_c%ROWTYPE
                      INDEX BY BINARY_INTEGER; 
                      
procedure  p_ExpenseDelete(p_msg OUT VARCHAR2);
procedure  p_ExpenseValidate(p_trans_date in DATE, p_msg out varchar2);
procedure  p_InvoiceExpenses (p_bank_code varchar2, p_status out varchar2,  p_count out NUMBER);
---=============================================================================
END FZKEPRC_EX;
/