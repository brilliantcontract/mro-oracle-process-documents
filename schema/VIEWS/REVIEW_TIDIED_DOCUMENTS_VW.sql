--------------------------------------------------------
--  DDL for View REVIEW_TIDIED_DOCUMENTS_VW
--------------------------------------------------------

  CREATE OR REPLACE FORCE EDITIONABLE VIEW "PROCESS_DOCUMENTS_SCH"."REVIEW_TIDIED_DOCUMENTS_VW" ("CARD_TITLE", "CARD_TEXT", "CARD_SUBTITLE", "CARD_SUBTEXT", "COUNTER") AS 
  SELECT
    '<a target="_blank" href="f?p=&APP_ID.:8:&APP_SESSION.&p8_document_pk='
    || MAX(pk)
    || '" class="t-Button t-Button--simple t-Button--hot">Delete</a>' AS card_title,
    '<object width="100%" height="600" data="'
    || url
    || '" type="application/pdf"></object>'                           AS card_text,
    CASE
        WHEN length(MAX(name)) > 50 THEN
            substr(MAX(name), 1, 50)
            || '...'
        ELSE
            '<h4><a href="' || url || '" target="_blank">'
            || MAX(name)
            || '</a></h4>'
    END                                                               AS card_subtitle,
    'Total documents: <strong>'
    || COUNT(*)
    || '</strong>'                                                    AS card_subtext,
    COUNT(*)                                                          AS counter
FROM
    tidied_documents
GROUP BY
    url
;
