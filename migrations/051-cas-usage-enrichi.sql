-- 051 · Colonnes facultatives de cas_usage (additif, rejouable) : mot-clé, intention, réponse citable.
ALTER TABLE cas_usage ADD COLUMN IF NOT EXISTS mot_cle text;
ALTER TABLE cas_usage ADD COLUMN IF NOT EXISTS intention text;
ALTER TABLE cas_usage ADD COLUMN IF NOT EXISTS reponse_citable text;
