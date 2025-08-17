--------------------------------------------------------
--  DDL for View REVIEW_MRO_UPLOADS_FIRST_RECORDS_VW
--------------------------------------------------------

  CREATE OR REPLACE FORCE EDITIONABLE VIEW "PROCESS_DOCUMENTS_SCH"."REVIEW_MRO_UPLOADS_FIRST_RECORDS_VW" ("ID", "NAME", "REVIEW_LINK") AS 
  SELECT
    id,
    MAX(name)         name,
    '<a href="https://mrosupply.com/-/'
    || id
    || '" target="_blank">Review</a>' review_link
FROM
    documents
GROUP BY
    id
ORDER BY
    id
FETCH FIRST 5 ROWS ONLY
;
