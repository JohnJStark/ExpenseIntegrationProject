/*******************************************************************************

  Project Unimarket eProcurement Interface

  NAME:    create_fzrgura.sql

  DESC:    Script to create the table
                  FISHRS.FZRGURA
          
           for Unimarket eProcurement Interface

  Modifications:
  Version  Date        Author       Comments
  -------  ----------  -----------  --------------------------------------------
  1.0      04/01/2013  STARK        Initial
  1.1      05/11/2022  STARK        Removed FZRGURA_DETAIL_CODE, not used.
  2.0      02/07/2025  STARK        ExpandedFZRGURA_EMPLOYEE_UNI field to 20.

*******************************************************************************/
WHENEVER SQLERROR CONTINUE;
--DROP TABLE FISHRS.FZRGURA CASCADE CONSTRAINTS PURGE;
BEGIN
    EXECUTE IMMEDIATE 'DROP TABLE FISHRS.FZRGURA CASCADE CONSTRAINTS PURGE';
EXCEPTION
    WHEN OTHERS THEN
        IF SQLCODE != -942 THEN
           RAISE;
        END IF;
END;
/
CREATE TABLE FISHRS.FZRGURA
  (
    FZRGURA_SYSTEM_ID         VARCHAR2(8)        NOT NULL,
    FZRGURA_SYSTEM_TIME_STAMP VARCHAR2(14)       NOT NULL,
    FZRGURA_DOC_CODE          VARCHAR2(8)        NOT NULL,
    FZRGURA_USER_ID           VARCHAR2(30)       NOT NULL,
    FZRGURA_EMPLOYEE_UNI      VARCHAR2(20)       NOT NULL,
    FZRGURA_PIDM              NUMBER(8,0),
    FZRGURA_ID                VARCHAR2(9),
    FZRGURA_TRAN_NUMBER       VARCHAR2(8)        NOT NULL,
    FZRGURA_DESC              VARCHAR2(35)       NOT NULL,
    FZRGURA_TERM_CODE         VARCHAR2(6)        NOT NULL,
    FZRGURA_ACCOUNT           VARCHAR2(60),
    FZRGURA_DR_CR_IND         VARCHAR2(1)        NOT NULL,
    FZRGURA_SRCE_CODE         VARCHAR2(1)        NOT NULL,
    FZRGURA_LAST_NAME         VARCHAR2(60 CHAR),
    FZRGURA_FIRST_NAME        VARCHAR2(60 CHAR),
    FZRGURA_MI                VARCHAR2(60 CHAR),
    FZRGURA_STREET_LINE1      VARCHAR2(75 CHAR),
    FZRGURA_STREET_LINE2      VARCHAR2(75 CHAR),
    FZRGURA_STREET_LINE3      VARCHAR2(75 CHAR),
    FZRGURA_CITY              VARCHAR2(50 CHAR),
    FZRGURA_STAT_CODE         VARCHAR2(3),
    FZRGURA_ZIP               VARCHAR2(30 CHAR),
    FZRGURA_NATN_CODE         VARCHAR2(5),
    FZRGURA_ATYP_CODE         VARCHAR2(2),
    FZRGURA_ATYP_SEQNO        NUMBER(2,0),
    FZRGURA_TRANS_DATE        DATE,
    FZRGURA_TRANS_AMT         NUMBER(17,2)       NOT NULL,
    FZRGURA_COAS_CODE         VARCHAR2(1),
    FZRGURA_ACCI_CODE         VARCHAR2(6),
    FZRGURA_FUND_CODE	        VARCHAR2(6),
    FZRGURA_ORGN_CODE	        VARCHAR2(6),        
    FZRGURA_ACCT_CODE         VARCHAR2(6),
    FZRGURA_PROG_CODE	        VARCHAR2(6),
    FZRGURA_ACTV_CODE	        VARCHAR2(6),
    FZRGURA_LOCN_CODE	        VARCHAR2(6),        
    FZRGURA_ACTIVITY_DATE     DATE               NOT NULL,
    FZRGURA_DETAIL_DESC       VARCHAR2(50),       
    FZRGURA_EXPENSE_TYPE      VARCHAR2(50),      
    FZRGURA_SUPPLIER_TYPE     VARCHAR2(50),         
    FZRGURA_SEQ_NO            NUMBER(7),
    FZRGURA_BANK_CODE         VARCHAR2(2),
    FZRGURA_CHANGE_DATE       DATE,
    FZRGURA_LOAD_IND          CHAR(1),
    FZRGURA_WO_CODE           VARCHAR2(15),
    FZRGURA_ERROR_MSG         VARCHAR2(200)
  );
  

COMMENT ON COLUMN FISHRS.FZRGURA.FZRGURA_SYSTEM_ID
IS
  'This column contains the system identifier from which the refund originated. Values: ACTRECV - Accounts Receivable, PAYROLL - Human Resources,ALUMNI - Alumni.';
  COMMENT ON COLUMN FISHRS.FZRGURA.FZRGURA_SYSTEM_TIME_STAMP
IS
  'This column contains a static date (format yyyymmddhh24miss) indicating when the job which created the refund(s) was run.';
  COMMENT ON COLUMN FISHRS.FZRGURA.FZRGURA_DOC_CODE
IS
  'This column identifies all refunds which belong to a given batch.';
  COMMENT ON COLUMN FISHRS.FZRGURA.FZRGURA_USER_ID
IS
  'This column contains the Oracle user id used when the job was run.';
  COMMENT ON COLUMN FISHRS.FZRGURA.FZRGURA_PIDM
IS
  'This column contains the PIDM for the account which has been issued a refund.';
  COMMENT ON COLUMN FISHRS.FZRGURA.FZRGURA_ID
IS
  'This field identifies the identification number of the person with an accounts payable transaction.';
  COMMENT ON COLUMN FISHRS.FZRGURA.FZRGURA_TRAN_NUMBER
IS
  'This field identifies the transaction number on the persons account associated with the refund transaction.';
  COMMENT ON COLUMN FISHRS.FZRGURA.FZRGURA_DESC
IS
  'This column contains the description of the FZRGURA_DETAIL_CODE as found in the corresponding sbraccd detail transaction.';
  COMMENT ON COLUMN FISHRS.FZRGURA.FZRGURA_TERM_CODE
IS
  'This field identifies the term the refund was applied to the persons account.';
  COMMENT ON COLUMN FISHRS.FZRGURA.FZRGURA_ACCOUNT
IS
  'This field identifies the accounts payable account number (Account B) associated with the refund detail code. This field is not used when Banner Finance is installed';
  COMMENT ON COLUMN FISHRS.FZRGURA.FZRGURA_DR_CR_IND
IS
  'This field indicates if the refund detail code is a debit or a credit. Valid values are D and C';
  COMMENT ON COLUMN FISHRS.FZRGURA.FZRGURA_SRCE_CODE
IS
  'This field identifies the source of how the refund transaction was entered onto the persons account.  The default value is: T - User entered transaction. All values are contained in the SATURN.STVSRCE table.';
  COMMENT ON COLUMN FISHRS.FZRGURA.FZRGURA_LAST_NAME
IS
  'This field identifies the last name of the person who has the accounts payable refund transaction.';
  COMMENT ON COLUMN FISHRS.FZRGURA.FZRGURA_FIRST_NAME
IS
  'This field identifies the first name of the person who has the accounts payable refund transaction.';
  COMMENT ON COLUMN FISHRS.FZRGURA.FZRGURA_MI
IS
  'This field identifies the middle name of the person who has the accounts payable refund transaction.';
  COMMENT ON COLUMN FISHRS.FZRGURA.FZRGURA_STREET_LINE1
IS
  'This field maintains the first line of the address associated with the person.';
  COMMENT ON COLUMN FISHRS.FZRGURA.FZRGURA_STREET_LINE2
IS
  'This field maintains the second line of the address associated with the person.';
  COMMENT ON COLUMN FISHRS.FZRGURA.FZRGURA_STREET_LINE3
IS
  'This field maintains the third line of the address associated with the person.';
  COMMENT ON COLUMN FISHRS.FZRGURA.FZRGURA_CITY
IS
  'This field maintains the city of the address associated with the person.';
  COMMENT ON COLUMN FISHRS.FZRGURA.FZRGURA_STAT_CODE
IS
  'This field maintains the state of the address associated with the person. All values are contained in the SATURN.STVSTAT table.';
  COMMENT ON COLUMN FISHRS.FZRGURA.FZRGURA_ZIP
IS
  'This field maintains the zip code of the address associated with the person.';
  COMMENT ON COLUMN FISHRS.FZRGURA.FZRGURA_NATN_CODE
IS
  'This field maintains the nation/country associated with the address of the person. All values are contained in the SATURN.STVNATN table.';
  COMMENT ON COLUMN FISHRS.FZRGURA.FZRGURA_ATYP_CODE
IS
  'ATYP CODE: Address type associated with the person.';
  COMMENT ON COLUMN FISHRS.FZRGURA.FZRGURA_ATYP_SEQNO
IS
  'ATYP SEQNO: Address sequence number associated with the person.';
  COMMENT ON COLUMN FISHRS.FZRGURA.FZRGURA_TRANS_DATE
IS
  'This column contains another static date in the format dd-mon-yyhh24miss.';
  COMMENT ON COLUMN FISHRS.FZRGURA.FZRGURA_TRANS_AMT
IS
  'This field indicates the amount of the refund entered on the persons account.';
  COMMENT ON COLUMN FISHRS.FZRGURA.FZRGURA_COAS_CODE
IS
  'Banner Finance Chart Of Accounts Code for the refund detail code';
  COMMENT ON COLUMN FISHRS.FZRGURA.FZRGURA_ACCI_CODE
IS
  'Banner Finance Index Code for the refund detail code';
  COMMENT ON COLUMN FISHRS.FZRGURA.FZRGURA_ACCT_CODE
IS
  'Banner Finance Account Code for the refund detail code';
  COMMENT ON COLUMN FISHRS.FZRGURA.FZRGURA_ACTIVITY_DATE
IS
  'This field specifies the date of the expense.';
  COMMENT ON COLUMN FISHRS.FZRGURA.FZRGURA_CHANGE_DATE
IS
  'This field specifies the most date record was created/changed.';  
  COMMENT ON COLUMN FISHRS.FZRGURA.FZRGURA_WO_CODE
IS
  'This is the week ending date, based on expense activity date used as the vendor invoice code (FABINVH_VEND_INV_CODE).';   
  COMMENT ON TABLE FISHRS.FZRGURA
IS
  'Accounting Feed Accounts Payable Table';
