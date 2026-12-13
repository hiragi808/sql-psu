-- задание 1
SELECT name 
FROM zelya 
WHERE difficult = 3;

-- задание 2
SELECT name 
FROM zelya 
WHERE difficult > 3 
ORDER BY difficult DESC, name ASC;
-- задание 3 
SELECT name 
FROM ingredient 
WHERE name LIKE 'корень%';
-- задание 4
SELECT name 
FROM zelya 
WHERE name LIKE '%(%';

-- задание 5
SELECT name FROM zelya
UNION
SELECT name FROM ingredient;

-- задание 6
SELECT name 
FROM ingredient 
WHERE id NOT IN (SELECT DISTINCT ingredient_id FROM recept);

--задание 7
SELECT DISTINCT zelya.name 
FROM zelya
JOIN recept ON zelya.id = recept.zelya_id
WHERE recept.ingredient_id = (SELECT ingredient.id FROM ingredient ORDER BY ingredient.cost DESC LIMIT 1);

--задание 8 
SELECT zelya.name AS zelya_name, type.name AS type_name, ingredient.name AS ingredient_name, recept.count
FROM recept
JOIN zelya ON recept.zelya_id = zelya.id
LEFT JOIN type ON zelya.type_id = type.id
JOIN ingredient ON recept.ingredient_id = ingredient.id;

--задание 9
SELECT AVG(ingredient.cost) AS average_cost 
FROM ingredient;

--задание 10
SELECT ingredient.name AS ingredient_name, zelya.name AS zelya_name
FROM ingredient
LEFT JOIN recept ON ingredient.id = recept.ingredient_id
LEFT JOIN zelya ON recept.zelya_id = zelya.id;

-- задание 11
SELECT type.name, AVG(zelya.difficult) AS average_difficulty
FROM type
LEFT JOIN zelya ON type.id = zelya.type_id
GROUP BY type.id, type.name;


--задание 12
SELECT zelya.name, SUM(ingredient.cost * recept.count) AS total_cost
FROM zelya
JOIN recept ON zelya.id = recept.zelya_id
JOIN ingredient ON recept.ingredient_id = ingredient.id
WHERE zelya.id IN (
    SELECT DISTINCT recept_sub.zelya_id 
    FROM recept AS recept_sub
    JOIN ingredient AS ingredient_sub ON recept_sub.ingredient_id = ingredient_sub.id 
    WHERE ingredient_sub.cost > 10
)
GROUP BY zelya.id, zelya.name
ORDER BY total_cost ASC;
-- задание 13
UPDATE ingredient 
SET cost = ingredient.cost * 2 
WHERE ingredient.name LIKE '%мандрагоры';
--задание 14
UPDATE ingredient 
SET cost = ingredient.cost * 3 
WHERE ingredient.id NOT IN (
    SELECT recept.ingredient_id 
    FROM recept
    JOIN zelya ON recept.zelya_id = zelya.id
    JOIN type ON zelya.type_id = type.id
    WHERE type.name = 'Очаровывающее'
);
-- задание 15
DELETE FROM recept 
WHERE recept.zelya_id IN (
    SELECT zelya.id 
    FROM zelya
    JOIN type ON zelya.type_id = type.id
    WHERE type.name = 'Усыпляющее'
);
--задание 16
DELETE FROM recept 
WHERE recept.zelya_id IN (
    SELECT recept_main.zelya_id 
    FROM recept AS recept_main
    JOIN ingredient AS ingredient_main ON recept_main.ingredient_id = ingredient_main.id
    GROUP BY recept_main.zelya_id
    HAVING SUM(ingredient_main.cost * recept_main.count) > (
        SELECT AVG(sum_cost) 
        FROM (
            SELECT SUM(ingredient_sub.cost * recept_sub.count) AS sum_cost 
            FROM recept AS recept_sub
            JOIN ingredient AS ingredient_sub ON recept_sub.ingredient_id = ingredient_sub.id
            GROUP BY recept_sub.zelya_id
        ) sub
    )
);


