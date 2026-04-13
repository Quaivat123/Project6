USE `estateadvance`;

-- Gan anh cho san pham PK-008 (ban lam viec + ghe ergonomic)
UPDATE accessory
SET image = 'pk-008.png'
WHERE productcode = 'PK-008';


UPDATE accessory
SET image = 'image.png'
WHERE productcode = 'PK-001';

UPDATE accessory
SET image = 'image1.png'
WHERE productcode = 'PK-002';

-- SET SQL_SAFE_UPDATES = 0;
-- use estateadvance;
-- UPDATE accessory
-- SET image = 'image3.png'
-- WHERE productcode = 'PK-004';

-- SET SQL_SAFE_UPDATES = 1;


