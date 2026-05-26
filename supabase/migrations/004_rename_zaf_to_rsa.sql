-- Rename South Africa team code from ZAF to RSA
-- No CASCADE UPDATE on FKs, so we use INSERT + DELETE strategy

-- 1. Create RSA team
INSERT INTO teams (id, name, "group")
VALUES ('RSA', 'África do Sul', 'A')
ON CONFLICT (id) DO NOTHING;

-- 2. Copy ZAF stickers as RSA stickers
INSERT INTO stickers (id, team_id, number, player_name, is_special)
SELECT 'RSA' || substring(id from 4), 'RSA', number, player_name, is_special
FROM stickers WHERE team_id = 'ZAF'
ON CONFLICT (id) DO NOTHING;

-- 3. Copy collection_stickers from ZAF to RSA sticker IDs
INSERT INTO collection_stickers (collection_id, sticker_id, owned, quantity_me, quantity_brother)
SELECT collection_id, 'RSA' || substring(sticker_id from 4), owned, quantity_me, quantity_brother
FROM collection_stickers WHERE sticker_id LIKE 'ZAF-%'
ON CONFLICT (collection_id, sticker_id) DO NOTHING;

-- 4. Delete old ZAF collection_stickers
DELETE FROM collection_stickers WHERE sticker_id LIKE 'ZAF-%';

-- 5. Update sticker_history (text field, no FK)
UPDATE sticker_history
SET sticker_code = 'RSA' || substring(sticker_code from 4)
WHERE sticker_code LIKE 'ZAF-%';

-- 6. Delete old ZAF stickers
DELETE FROM stickers WHERE team_id = 'ZAF';

-- 7. Delete old ZAF team
DELETE FROM teams WHERE id = 'ZAF';
