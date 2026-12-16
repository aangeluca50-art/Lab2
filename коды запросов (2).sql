-- Вариант 40. Задание 1 - Выбрать все редкие предметы из коллекции стеклянных доспехов.
SELECT i.*
FROM items i
JOIN item_types it ON i.type_id = it.type_id
WHERE it.collection = 'Стеклянные доспехи'
  AND i.rarity = 'Редкий'

-- Вариант 40. Задание 2 - Выбрать все железные кирасы, вероятность нахождения которых ниже 20%.
SELECT i.item_id, i.name, it.spawn_probability
FROM items i
JOIN item_types it ON i.type_id = it.type_id
WHERE it.type_name ILIKE '%кираса%'
  AND i.name ILIKE '%желез%'
  AND CAST(REPLACE(it.spawn_probability, '%', '') AS numeric) < 20;

-- Вариант 40. Задание 3 - Создать таблицу, содержащую данные 1 запроса с указанием коллекций и вероятностей нахождения в игре.
SELECT i.item_id, i.name, i.rarity, i.price, i.can_trade, i.can_sell, it.type_id,
       it.collection, it.spawn_probability
INTO glass_items
FROM items i
JOIN item_types it ON i.type_id = it.type_id
WHERE it.collection = 'Стеклянные доспехи'
  AND i.rarity = 'Редкий';

-- Вариант 40. Задание 4 - Добавить в созданную таблицу все предметы, стоимость которых кратна 200 рублям.
INSERT INTO glass_items (item_id, name, rarity, price, can_trade, can_sell, collection, spawn_probability)
SELECT i.item_id, i.name, i.rarity, i.price, i.can_trade, i.can_sell,
       it.collection, it.spawn_probability
FROM items i
JOIN item_types it ON i.type_id = it.type_id
WHERE i.price % 200 = 0
  AND NOT EXISTS (SELECT 1 FROM glass_items gi WHERE gi.item_id = i.item_id);

-- Вариант 40. Задание 5 - В созданной таблицы уменьшить до нуля вероятность нахождения всем предметам, которые можно продать.
UPDATE glass_items
SET spawn_probability = 0
WHERE can_sell = true;

-- Вариант 40. Задание 6 - Удалить из созданной таблицы все предметы, характеристика которых состоит меньше, чем из 5 слов.
DELETE FROM glass_items gi
USING items i
WHERE gi.item_id = i.item_id
  AND array_length(regexp_split_to_array(trim(i.description), '\s+'), 1) < 5;

-- Вариант 40. Задание 7 - Посчитать среднюю вероятность нахождения в игре для каждого наименования предмета одежды.
SELECT i.name, AVG((it.spawn_probability) AS avg_probability
FROM items i
JOIN item_types it ON i.type_id = it.type_id
WHERE it.is_clothing = true
GROUP BY i.name;