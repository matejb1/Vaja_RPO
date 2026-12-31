USE [eshop];

-- ---------------------------------------------------------------------------
-- USER
-- ---------------------------------------------------------------------------
INSERT INTO [dbo].[USER] ([USERNAME], [FIRST_NAME], [LAST_NAME], [EMAIL], [PHONE], [LAST_MODIFIED_BY], [LAST_MODIFIED_DATE], [CREATED_DATE], [CREATED_BY])
VALUES
  (N'admin', N'Administrator', N'Administrator', N'admin@example.com', N'000 000 000', 'system', '2026-12-11', '2026-12-11', 'system'),
  (N'mojcak', N'Mojca', N'Kovač', N'mojca.kovac@tacek.example', N'040 111 222', 'system', '2026-12-11', '2026-12-11', 'system'),
  (N'lukah', N'Luka', N'Horvat', N'luka.horvat@tacek.example', N'000 000 000', 'system', '2026-12-11', '2026-12-11', 'system');


-- ---------------------------------------------------------------------------
-- ADDRESS (kupci)
-- ---------------------------------------------------------------------------
INSERT INTO [dbo].[ADDRESS] ([STREET_NAME], [STREET_NUMBER], [POSTAL_CODE], [CITY], [ID_USER], [LAST_MODIFIED_BY], [LAST_MODIFIED_DATE], [CREATED_DATE], [CREATED_BY])
VALUES
  ('Trubarjeva ulica', '12', '1000', 'Ljubljana', (SELECT ID FROM [dbo].[USER] WHERE USERNAME = 'admin'),       'system', '2026-12-11', '2026-12-11', 'system'),
  ('Glavni trg',       '7',  '8000', 'Novo mesto', (SELECT ID FROM [dbo].[USER] WHERE USERNAME = 'mojcak'), 'system', '2026-12-11', '2026-12-11', 'system'),
  ('Gosposka ulica',   '3',  '2000', 'Maribor',   (SELECT ID FROM [dbo].[USER] WHERE USERNAME = 'lukah'), 'system', '2026-12-11', '2026-12-11', 'system');


-- ---------------------------------------------------------------------------
-- NOTIFICATION
-- ---------------------------------------------------------------------------
INSERT INTO [dbo].[NOTIFICATION] ([ID_SHOP], [EXPIRATION_DATE], [TITLE], [DESCRIPTION], [LAST_MODIFIED_BY], [LAST_MODIFIED_DATE], [CREATED_DATE], [CREATED_BY])
VALUES
  ((SELECT ID FROM [dbo].[SHOP] WHERE NAME = N'Taček BTC Ljubljana'), '2026-12-31',
   N'Praznični delovni čas', N'24. in 31. decembra smo odprti do 15:00.', 'system', '2026-12-11', '2026-12-11', 'system'),
  ((SELECT ID FROM [dbo].[SHOP] WHERE NAME = N'Taček Europark Maribor'), '2027-01-15',
   N'Zimska akcija', N'20 % popusta na vse seno in priboljške.', 'system', '2026-12-11', '2026-12-11', 'system'),
  ((SELECT ID FROM [dbo].[SHOP] WHERE NAME = N'Taček Qlandia Novo mesto'), '2026-11-30',
   N'Otvoritev poslovalnice', N'Vabljeni na otvoritev nove poslovalnice v Qlandii!', 'system', '2026-12-11', '2026-12-11', 'system');


-- ---------------------------------------------------------------------------
-- ORDER
-- ---------------------------------------------------------------------------
INSERT INTO [dbo].[ORDER] ([ID_STATUS], [ID_USER], [ID_CART], [TOTAL_PRICE_VAT], [VAT], [TOTAL_PRICE_NO_VAT], [STREET_NAME], [STREET_NUMBER], [POSTAL_CODE], [CITY], [FIRST_NAME], [LAST_NAME], [EMAIL], [IS_CARD], [IS_DELIVERY], [DELIVERY_PRICE], [LAST_MODIFIED_BY], [LAST_MODIFIED_DATE], [CREATED_DATE], [CREATED_BY])
VALUES
  ((SELECT ID FROM [dbo].[ORDER_STATUS] WHERE CODE = 'DELIVERED'),
   (SELECT ID FROM [dbo].[USER] WHERE USERNAME = 'admin'),
   NULL,
   19.10, 2.90, 13.20,
   'Trubarjeva ulica', '12', '1000', 'Ljubljana', 'Administrator', 'Administrator', 'admin@example.com', 1, 1, 3.00,
   'system', '2026-12-01', '2026-12-01', 'system');

-- ---------------------------------------------------------------------------
-- ADDITIONAL ORDERS FOR admin USER TO SHOW PAGINATION
-- ---------------------------------------------------------------------------
INSERT INTO [dbo].[ORDER] ([ID_STATUS], [ID_USER], [ID_CART], [TOTAL_PRICE_VAT], [VAT], [TOTAL_PRICE_NO_VAT], [STREET_NAME], [STREET_NUMBER], [POSTAL_CODE], [CITY], [FIRST_NAME], [LAST_NAME], [EMAIL], [IS_CARD], [IS_DELIVERY], [DELIVERY_PRICE], [LAST_MODIFIED_BY], [LAST_MODIFIED_DATE], [CREATED_DATE], [CREATED_BY])
SELECT
  (SELECT ID FROM [dbo].[ORDER_STATUS] WHERE CODE = 'DELIVERED'),
  (SELECT ID FROM [dbo].[USER] WHERE USERNAME = 'admin'),
  NULL, o.TOTAL_VAT, o.VAT, o.TOTAL_NO_VAT,
  'Trubarjeva ulica', '12', '1000', 'Ljubljana', 'Administrator', 'Administrator', 'admin@example.com', 1, 1, 3.00,
  'system', o.D, o.D, 'system'
FROM (VALUES
  (CAST('2026-11-02' AS DATETIME2),  9.10, 1.10,  5.00),
  (CAST('2026-11-05' AS DATETIME2), 10.80, 1.40,  6.40),
  (CAST('2026-11-08' AS DATETIME2), 21.30, 3.30, 15.00),
  (CAST('2026-11-10' AS DATETIME2), 13.00, 1.80,  8.20),
  (CAST('2026-11-12' AS DATETIME2),  6.90, 0.70,  3.20),
  (CAST('2026-11-15' AS DATETIME2), 19.10, 2.90, 13.20),
  (CAST('2026-11-18' AS DATETIME2), 27.40, 4.40, 20.00),
  (CAST('2026-11-20' AS DATETIME2), 20.80, 3.20, 14.60),
  (CAST('2026-11-23' AS DATETIME2), 15.20, 2.20, 10.00),
  (CAST('2026-11-26' AS DATETIME2), 14.70, 2.10,  9.60),
  (CAST('2026-11-28' AS DATETIME2), 29.10, 4.70, 21.40),
  (CAST('2026-11-30' AS DATETIME2), 16.90, 2.50, 11.40)
) AS o(D, TOTAL_VAT, VAT, TOTAL_NO_VAT);

-- ---------------------------------------------------------------------------
-- ORDER_ITEM
-- ---------------------------------------------------------------------------
INSERT INTO [dbo].[ORDER_ITEM] ([QUANTITY], [ID_ORDER], [ID_ITEM], [ITEM_PRICE_VAT], [ITEM_PRICE_NO_VAT], [VAT], [LAST_MODIFIED_BY], [LAST_MODIFIED_DATE], [CREATED_DATE], [CREATED_BY])
VALUES
  (2,
   (SELECT ID FROM [dbo].[ORDER] WHERE EMAIL = 'admin@example.com' AND CREATED_DATE = '2026-12-01'),
   (SELECT ID FROM [dbo].[ITEM] WHERE TITLE = 'JR Farm seno z regratom 1 kg'),
   6.10, 5.00, 0.22, 'system', '2026-12-01', '2026-12-01', 'system'),
  (1,
   (SELECT ID FROM [dbo].[ORDER] WHERE EMAIL = 'admin@example.com' AND CREATED_DATE = '2026-12-01'),
   (SELECT ID FROM [dbo].[ITEM] WHERE TITLE = 'Vitakraft Kracker z medom'),
   3.90, 3.20, 0.22, 'system', '2026-12-01', '2026-12-01', 'system');


-- ---------------------------------------------------------------------------
-- ORDER ITEMS TO FILL ADDITIONAL ORDERS OF admin USER TO SHOW PAGINATION
-- ---------------------------------------------------------------------------
INSERT INTO [dbo].[ORDER_ITEM] ([QUANTITY], [ID_ORDER], [ID_ITEM], [ITEM_PRICE_VAT], [ITEM_PRICE_NO_VAT], [VAT], [LAST_MODIFIED_BY], [LAST_MODIFIED_DATE], [CREATED_DATE], [CREATED_BY])
SELECT oi.QTY, ord.ID, itm.ID, oi.PRICE_VAT, oi.PRICE_NO_VAT, 0.22, 'system', oi.D, oi.D, 'system'
FROM (VALUES
  (CAST('2026-11-02' AS DATETIME2), 'JR Farm seno z regratom 1 kg', 1, 6.10, 5.00),
  (CAST('2026-11-05' AS DATETIME2), 'Vitakraft Kracker z medom',    2, 3.90, 3.20),
  (CAST('2026-11-08' AS DATETIME2), 'JR Farm seno z regratom 1 kg', 3, 6.10, 5.00),
  (CAST('2026-11-10' AS DATETIME2), 'JR Farm seno z regratom 1 kg', 1, 6.10, 5.00),
  (CAST('2026-11-10' AS DATETIME2), 'Vitakraft Kracker z medom',    1, 3.90, 3.20),
  (CAST('2026-11-12' AS DATETIME2), 'Vitakraft Kracker z medom',    1, 3.90, 3.20),
  (CAST('2026-11-15' AS DATETIME2), 'JR Farm seno z regratom 1 kg', 2, 6.10, 5.00),
  (CAST('2026-11-15' AS DATETIME2), 'Vitakraft Kracker z medom',    1, 3.90, 3.20),
  (CAST('2026-11-18' AS DATETIME2), 'JR Farm seno z regratom 1 kg', 4, 6.10, 5.00),
  (CAST('2026-11-20' AS DATETIME2), 'JR Farm seno z regratom 1 kg', 1, 6.10, 5.00),
  (CAST('2026-11-20' AS DATETIME2), 'Vitakraft Kracker z medom',    3, 3.90, 3.20),
  (CAST('2026-11-23' AS DATETIME2), 'JR Farm seno z regratom 1 kg', 2, 6.10, 5.00),
  (CAST('2026-11-26' AS DATETIME2), 'Vitakraft Kracker z medom',    3, 3.90, 3.20),
  (CAST('2026-11-28' AS DATETIME2), 'JR Farm seno z regratom 1 kg', 3, 6.10, 5.00),
  (CAST('2026-11-28' AS DATETIME2), 'Vitakraft Kracker z medom',    2, 3.90, 3.20),
  (CAST('2026-11-30' AS DATETIME2), 'JR Farm seno z regratom 1 kg', 1, 6.10, 5.00),
  (CAST('2026-11-30' AS DATETIME2), 'Vitakraft Kracker z medom',    2, 3.90, 3.20)
) AS oi(D, TITLE, QTY, PRICE_VAT, PRICE_NO_VAT)
JOIN [dbo].[ORDER] ord ON ord.EMAIL = 'admin@example.com' AND ord.CREATED_DATE = oi.D
JOIN [dbo].[ITEM] itm ON itm.TITLE = oi.TITLE;


-- ---------------------------------------------------------------------------
-- REVIEW
-- ---------------------------------------------------------------------------
INSERT INTO [dbo].[REVIEW] ([RATING], [ID_USER], [ID_ITEM], [DESCRIPTION], [LAST_MODIFIED_BY], [LAST_MODIFIED_DATE], [CREATED_DATE], [CREATED_BY])
VALUES
  (5, (SELECT ID FROM [dbo].[USER] WHERE USERNAME = 'admin'),
      (SELECT ID FROM [dbo].[ITEM] WHERE TITLE = N'JR Farm seno z regratom 1 kg'),
      N'Zajčki ga obožujejo, seno je sveže in dišeče.', 'system', '2026-12-05', '2026-12-05', 'system'),
  (4, (SELECT ID FROM [dbo].[USER] WHERE USERNAME = 'mojcak'),
      (SELECT ID FROM [dbo].[ITEM] WHERE TITLE = N'Vitakraft Kracker z medom'),
      N'Hrček je navdušen, malo dražje kot drugje.', 'system', '2026-12-06', '2026-12-06', 'system'),
  (2, (SELECT ID FROM [dbo].[USER] WHERE USERNAME = 'lukah'),
      (SELECT ID FROM [dbo].[ITEM] WHERE TITLE = N'Trixie kletka za zajce 100 cm'),
      NULL, 'system', '2026-12-07', '2026-12-07', 'system');
