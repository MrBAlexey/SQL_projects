COMMENT ON COLUMN person_discounts.id IS 'primary key / первичный ключ';

COMMENT ON COLUMN person_discounts.person_id IS 'person identifier / уникальный номер клиента';

COMMENT ON COLUMN person_discounts.pizzeria_id IS ' pizzeria identifier / уникальный номер пиццерии';

COMMENT ON COLUMN person_discounts.discount IS 'discount for client and pizzeria / скидка клиента и пиццерии';

COMMENT ON TABLE person_discounts IS 'person discount / таблица скидок';
