-- Correction de type : le libelle 'CORDE ①' du classeur d'inventaire correspond en
-- realite au type 'CORDE_SIMPLE', deja existant dans la base.
-- Ce script rattache toutes les references existantes a 'CORDE_SIMPLE' puis supprime
-- le type 'CORDE ①'. A executer dans phpMyAdmin APRES 04_import_inventaire_20260213.sql.

-- 1. S'assurer que le type 'CORDE_SIMPLE' existe (operation sans effet s'il est deja present)
INSERT INTO types_epi (code, libelle, actif)
SELECT 'CORDE_SIMPLE', 'Corde Simple', 1 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM types_epi WHERE code = 'CORDE_SIMPLE');

-- 2. Rattacher le materiel importe sous 'CORDE ①' au type 'CORDE_SIMPLE'
UPDATE materiel
SET type_id = (SELECT id FROM types_epi WHERE code = 'CORDE_SIMPLE')
WHERE type_id = (SELECT id FROM types_epi WHERE code = 'CORDE ①');

-- 3. Rattacher les lignes de demandes d'emprunt historiques qui referenceaient 'CORDE ①'
UPDATE demandes_emprunt_lignes
SET type_id = (SELECT id FROM types_epi WHERE code = 'CORDE_SIMPLE')
WHERE type_id = (SELECT id FROM types_epi WHERE code = 'CORDE ①');

-- 4. Supprimer le type 'CORDE ①' devenu inutile
DELETE FROM types_epi WHERE code = 'CORDE ①';
