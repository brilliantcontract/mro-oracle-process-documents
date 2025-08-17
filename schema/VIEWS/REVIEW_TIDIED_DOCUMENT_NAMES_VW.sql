--------------------------------------------------------
--  DDL for View REVIEW_TIDIED_DOCUMENT_NAMES_VW
--------------------------------------------------------

  CREATE OR REPLACE FORCE EDITIONABLE VIEW "PROCESS_DOCUMENTS_SCH"."REVIEW_TIDIED_DOCUMENT_NAMES_VW" ("RENAME_BUTTON", "NAME", "COUNTER") AS 
  WITH tb1 AS (
    SELECT
        name,
        MAX(pk) pk,
        COUNT(*) counter
    FROM
        tidied_documents
    GROUP BY
        name
)
    SELECT
        '<a target="_blank" href="' || apex_page.get_url(
                   p_page   => 10,
                   p_items  => 'P10_DOCUMENT_PK,P10_DOCUMENT_NAME',
                   p_values => pk || ',' || replace(name, ',', '-')
               ) || '" class="t-Button t-Button--simple t-Button--hot">Rename</a>' rename_button,
        name,
        counter
    FROM
        tb1
    ORDER BY
        counter DESC
;
