--------------------------------------------------------
--  DDL for View REVIEW_MRO_UPLOADS_RANDOM_RECORDS_VW
--------------------------------------------------------

  CREATE OR REPLACE FORCE EDITIONABLE VIEW "PROCESS_DOCUMENTS_SCH"."REVIEW_MRO_UPLOADS_RANDOM_RECORDS_VW" ("ID", "NAME", "REVIEW_LINK") AS 
  SELECT
    id,
    name              name,
    '<a href="https://mrosupply.com/-/'
    || id
    || '" target="_blank">Review</a>' review_link
FROM
    (
        SELECT
            *
        FROM
            tidied_documents
        ORDER BY
            dbms_random.value((
                SELECT
                    MIN(id)
                FROM
                    tidied_documents
            ),(
                SELECT
                    MAX(id)
                FROM
                    tidied_documents
            ))
    ) t1
FETCH FIRST 5 ROWS ONLY
;
