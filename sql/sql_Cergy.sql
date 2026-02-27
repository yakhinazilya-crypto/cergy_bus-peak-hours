CREATE DATABASE cergy_transport;
USE cergy_transport;

SELECT DISTINCT LIBELLE_LIGNE 
FROM bus_data 
WHERE LIBELLE_LIGNE LIKE '%CERGY%'
   OR LIBELLE_LIGNE LIKE '%PREF%';



CREATE OR REPLACE VIEW bus_analysis_complete AS
SELECT 
    CODE_STIF_TRNS AS code_transport,
    CODE_STIF_LIGNE AS code_ligne,
    LIBELLE_LIGNE AS nom_ligne,
    CAT_JOUR AS code_jour,
    TRNC_HORR_60 AS creneau_horaire,
    Pourcentage_validations AS taux_validation,
    CAST(SUBSTRING_INDEX(TRNC_HORR_60, 'H', 1) AS UNSIGNED) AS heure_tri,
    CASE 
        WHEN CAT_JOUR = 'JOVS' THEN 'Lundi-Vendredi (Vacances)'
        WHEN CAT_JOUR = 'JOHV' THEN 'Lundi-Vendredi (Hors vacances)'
        WHEN CAT_JOUR = 'SAVS' THEN 'Samedi (Vacances)'
        WHEN CAT_JOUR = 'SAHV' THEN 'Samedi (Hors vacances)'
        WHEN CAT_JOUR = 'DIJFP' THEN 'Dimanche/Jour férié'
        ELSE CAT_JOUR
    END AS type_jour,
    CASE 
        WHEN CAT_JOUR IN ('JOVS', 'JOHV') THEN 'Semaine'
        WHEN CAT_JOUR IN ('SAVS', 'SAHV') THEN 'Samedi'
        WHEN CAT_JOUR = 'DIJFP' THEN 'Dimanche/Férié'
    END AS categorie_jour
FROM bus_data
WHERE (
    LIBELLE_LIGNE LIKE '%CERGY%PREF%'
    OR LIBELLE_LIGNE LIKE '%PREF%CERGY%'
    OR LIBELLE_LIGNE LIKE '%Cergy Préfecture%'
    OR LIBELLE_LIGNE LIKE '%CERGY (PREFECTURE%'
    OR LIBELLE_LIGNE LIKE '%Cergy-Préfecture RER%'
    OR LIBELLE_LIGNE LIKE '%CERGY PREFECTURE%'
);


SELECT DISTINCT LIBELLE_LIGNE FROM bus_analysis_complete;

SELECT DISTINCT LIBELLE_LIGNE 
FROM bus_data 
LIMIT 10;

SELECT DISTINCT LIBELLE_LIGNE 
FROM bus_data 
WHERE LIBELLE_LIGNE LIKE '%Cergy%'
LIMIT 20;

SELECT COUNT(*) FROM bus_data;


CREATE OR REPLACE VIEW bus_analysis_complete AS
SELECT 
    CODE_STIF_TRNS AS code_transport,
    CODE_STIF_LIGNE AS code_ligne,
    LIBELLE_LIGNE AS nom_ligne,
    CAT_JOUR AS code_jour,
    TRNC_HORR_60 AS creneau_horaire,
    Pourcentage_validations AS taux_validation,
    CAST(SUBSTRING_INDEX(TRNC_HORR_60, 'H', 1) AS UNSIGNED) AS heure_tri,
    CASE 
        WHEN CAT_JOUR = 'JOVS' THEN 'Lundi-Vendredi (Vacances)'
        WHEN CAT_JOUR = 'JOHV' THEN 'Lundi-Vendredi (Hors vacances)'
        WHEN CAT_JOUR = 'SAVS' THEN 'Samedi (Vacances)'
        WHEN CAT_JOUR = 'SAHV' THEN 'Samedi (Hors vacances)'
        WHEN CAT_JOUR = 'DIJFP' THEN 'Dimanche/Jour férié'
        ELSE CAT_JOUR
    END AS type_jour,
    CASE 
        WHEN CAT_JOUR IN ('JOVS', 'JOHV') THEN 'Semaine'
        WHEN CAT_JOUR IN ('SAVS', 'SAHV') THEN 'Samedi'
        WHEN CAT_JOUR = 'DIJFP' THEN 'Dimanche/Férié'
    END AS categorie_jour
FROM bus_data
WHERE UPPER(LIBELLE_LIGNE) LIKE UPPER('%Cergy%');

SELECT DISTINCT nom_ligne 
FROM bus_analysis_complete
LIMIT 20;


