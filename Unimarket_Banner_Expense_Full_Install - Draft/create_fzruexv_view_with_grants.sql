-- -----------------------------------------------------------------------------
--                 UNIMARKET EASYCONNECT 4.5
-- -----------------------------------------------------------------------------
-- Script Name : create_fzruexv_view_with_grants.sql
-- Date        :  12/12/2025 
-- -----------------------------------------------------------------------------
-- Description : View for Expenses Tracker Report. Includes grant to UNICON.
-- -----------------------------------------------------------------------------
-- To Do       : 1. Run the first 3 grants below under a user with privilege's 
--                  to do the grants to FISHRS (BANINST1).
--                  		Function - f_format_name()
--                  		Select on table fimsmgr.fabinck
--               2. Run the script to build the View fzruexv.
--               3. Run the final grant to UNICON.
-- -----------------------------------------------------------------------------
GRANT EXECUTE ON baninst1.f_format_name TO fishrs WITH GRANT OPTION;
GRANT SELECT, UPDATE ON fimsmgr.fabinvh TO fishrs WITH GRANT OPTION;
GRANT SELECT, INSERT, UPDATE ON fimsmgr.fobtext TO fishrs WITH GRANT OPTION;
GRANT SELECT ON fimsmgr.fabinck TO fishrs WITH GRANT OPTION;
GRANT SELECT ON fimsmgr.ftvfspd TO fishrs WITH GRANT OPTION;
-- BUILD VIEW
--DROP VIEW fishrs.fzruexv;  -- (IF EXISTS)
BEGIN
    EXECUTE IMMEDIATE 'DROP VIEW FISHRS.FZRUEXV';
EXCEPTION
    WHEN OTHERS THEN
        IF SQLCODE != -942 THEN
           RAISE;
        END IF;
END;
/
CREATE OR REPLACE FORCE EDITIONABLE VIEW fishrs.fzruexv AS
    SELECT
        fabinvh_code                         AS fzruexv_invoice_code,
        fabinvh_invoice_date                 AS fzruexv_invoice_date,
        spriden_id                           AS fzruexv_vendor_id,
        f_format_name(spriden_pidm, 'LFMI')  AS fzruexv_vendor_name,
        fabinvh_bank_code                    AS fzruexv_bank_code,
        fabinvh_open_paid_ind                AS fzruexv_open_paid_ind,
        fobtext_text                         AS fzruexv_fobtext,
        fabinck_check_num                    AS fzruexv_check_num,
        fabinck_check_date                   AS fzruexv_check_date,
        fabinck_net_amt                      AS fzruexv_check_net_amount,
        ftvfspd_fsyr_code                    AS fzruexv_fsyr_code,
        ftvfspd_fspd_code                    AS fzruexv_fspd_code
    FROM
        saturn.spriden,
        fimsmgr.fabinvh,
        fimsmgr.fobtext,
        fimsmgr.fabinck, 
        fimsmgr.ftvfspd
    WHERE
        fabinvh_code LIKE 'EC%'                        --[NEEDS CUSTOMER DATA]--
        AND fabinvh_code = fobtext_code (+)
        AND 10 = fobtext_seq_num (+)
        AND fabinvh_code = fabinck_invh_code (+)
        AND fabinvh_vend_pidm = spriden_pidm
        AND spriden_change_ind IS NULL
        AND ftvfspd_coas_code = '1'                    --[NEEDS CUSTOMER DATA]--
        AND trunc(fabinvh_invoice_date) BETWEEN ftvfspd_prd_start_date AND ftvfspd_prd_end_date;
-- Grant to UNICON
GRANT SELECT ON fishrs.FZRUEXV TO UNICON;