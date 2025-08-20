    INSERT INTO person_discounts (id, person_id, pizzeria_id, discount)
    SELECT
-- row_number() over () as id:
-- Эта функция генерирует уникальный номер строки для каждой строки результата.
-- over (): Указывает, что номер строки будет генерироваться для всего результата, без каких-либо разделений.
-- as id: Присваивает этому значению псевдоним id.
        row_number() OVER() AS id,
        person_id,
        menu.pizzeria_id,
-- Конструкция CASE, которая используется для определения значения скидки.
-- when count(*) = 1 then 10.5: Если количество заказов для данного человека и пиццерии равно 1, то скидка будет 10.5%.
-- when count(*) = 2 then 22: Если количество заказов равно 2, то скидка будет 22%.
-- else 30: В любом другом случае (если количество заказов больше 2) скидка будет 30%.
    CASE 
        WHEN count(*) = 1 THEN 10.5
        WHEN count(*) = 2 THEN 22
        ELSE 30
    END AS discount
FROM person_order po
    JOIN menu on menu.id = po.menu_id
-- Указывает, что результаты должны быть сгруппированы по person_id и pizzeria_id.
-- Это необходимо для того, чтобы функция count(*) могла подсчитать количество заказов 
-- для каждой уникальной комбинации person_id и pizzeria_id.
GROUP BY person_id, menu.pizzeria_id;

