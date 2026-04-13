USE `estateadvance`;

-- Dat file anh vao: src/main/resources/static/images/buildings/
-- Vi du: building-1.png, building-2.png
-- Workbench thuong bat safe update mode, nen dung id de update.

SELECT id, name, avatar
FROM building
ORDER BY id;



UPDATE building
SET avatar = 'building-2.png'
WHERE id = 2;

USE estateadvance;

UPDATE building
SET avatar = 'image4.png'
WHERE id = 1;