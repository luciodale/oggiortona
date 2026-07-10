-- Split contact number into phone (call) and whatsapp (WhatsApp).
-- Backfill: every existing number is copied into whatsapp so current rows keep
-- their WhatsApp button. Going forward whatsapp can be left empty (no WhatsApp
-- icon) while phone still powers the call button.

ALTER TABLE restaurants ADD COLUMN whatsapp TEXT;
ALTER TABLE stores ADD COLUMN whatsapp TEXT;
ALTER TABLE events ADD COLUMN whatsapp TEXT;

UPDATE restaurants SET whatsapp = phone WHERE phone IS NOT NULL AND phone != '';
UPDATE stores SET whatsapp = phone WHERE phone IS NOT NULL AND phone != '';
UPDATE events SET whatsapp = phone WHERE phone IS NOT NULL AND phone != '';
