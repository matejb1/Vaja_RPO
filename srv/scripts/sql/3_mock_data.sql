USE [eshop];

-- ---------------------------------------------------------------------------
-- USER
-- ---------------------------------------------------------------------------
INSERT INTO [dbo].[USER] ([USERNAME], [FIRST_NAME], [LAST_NAME], [EMAIL], [PHONE], [LAST_MODIFIED_BY], [LAST_MODIFIED_DATE], [CREATED_DATE], [CREATED_BY])
VALUES
  (N'admin', N'Administrator', N'Administrator', N'admin@localhost', NULL, 'system', '2026-12-11', '2026-12-11', 'system'),
  (N'mojca.kovac', N'Mojca', N'Kovač', N'mojca.kovac@tacek.example', N'+386 40 111 222', 'system', '2026-12-11', '2026-12-11', 'system'),
  (N'luka.horvat', N'Luka', N'Horvat', N'luka.horvat@tacek.example', NULL, 'system', '2026-12-11', '2026-12-11', 'system');


-- ---------------------------------------------------------------------------
-- ADDRESS (kupci)
-- ---------------------------------------------------------------------------
INSERT INTO [dbo].[ADDRESS] ([STREET_NAME], [STREET_NUMBER], [POSTAL_CODE], [CITY], [ID_USER], [LAST_MODIFIED_BY], [LAST_MODIFIED_DATE], [CREATED_DATE], [CREATED_BY])
VALUES
  ('Trubarjeva ulica', '12', '1000', 'Ljubljana', (SELECT ID FROM [dbo].[USER] WHERE USERNAME = 'admin'),       'system', '2026-12-11', '2026-12-11', 'system'),
  ('Glavni trg',       '7',  '8000', 'Novo mesto', (SELECT ID FROM [dbo].[USER] WHERE USERNAME = 'mojca.kovac'), 'system', '2026-12-11', '2026-12-11', 'system'),
  ('Gosposka ulica',   '3',  '2000', 'Maribor',   (SELECT ID FROM [dbo].[USER] WHERE USERNAME = 'luka.horvat'), 'system', '2026-12-11', '2026-12-11', 'system');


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
INSERT INTO [dbo].[ORDER] ([ID_STATUS], [ID_USER], [ID_CART], [TOTAL_PRICE_VAT], [VAT], [TOTAL_PRICE_NO_VAT], [STREET_NAME], [STREET_NUMBER], [POSTAL_CODE], [CITY], [FIRST_NAME], [LAST_NAME], [EMAIL], [IS_CARD], [LAST_MODIFIED_BY], [LAST_MODIFIED_DATE], [CREATED_DATE], [CREATED_BY])
VALUES
  ((SELECT ID FROM [dbo].[ORDER_STATUS] WHERE CODE = 'DELIVERED'),
   (SELECT ID FROM [dbo].[USER] WHERE USERNAME = 'admin'),
   NULL,
   14.46, 1.26, 13.20,
   'Trubarjeva ulica', '12', '1000', 'Ljubljana', 'Administrator', 'Administrator', 'admin@localhost', 1,
   'system', '2026-12-01', '2026-12-01', 'system');


-- ---------------------------------------------------------------------------
-- ORDER_ITEM
-- ---------------------------------------------------------------------------
INSERT INTO [dbo].[ORDER_ITEM] ([QUANTITY], [ID_ORDER], [ID_ITEM], [ITEM_PRICE_VAT], [ITEM_PRICE_NO_VAT], [VAT], [LAST_MODIFIED_BY], [LAST_MODIFIED_DATE], [CREATED_DATE], [CREATED_BY])
VALUES
  (2,
   (SELECT ID FROM [dbo].[ORDER] WHERE EMAIL = 'admin@localhost' AND CREATED_DATE = '2026-12-01'),
   (SELECT ID FROM [dbo].[ITEM] WHERE TITLE = 'JR Farm seno z regratom 1 kg'),
   6.10, 5.00, 0.22, 'system', '2026-12-01', '2026-12-01', 'system'),
  (1,
   (SELECT ID FROM [dbo].[ORDER] WHERE EMAIL = 'admin@localhost' AND CREATED_DATE = '2026-12-01'),
   (SELECT ID FROM [dbo].[ITEM] WHERE TITLE = 'Vitakraft Kracker z medom'),
   3.90, 3.20, 0.22, 'system', '2026-12-01', '2026-12-01', 'system');


-- ---------------------------------------------------------------------------
-- REVIEW
-- ---------------------------------------------------------------------------
INSERT INTO [dbo].[REVIEW] ([RATING], [ID_USER], [ID_ITEM], [DESCRIPTION], [LAST_MODIFIED_BY], [LAST_MODIFIED_DATE], [CREATED_DATE], [CREATED_BY])
VALUES
  (5, (SELECT ID FROM [dbo].[USER] WHERE USERNAME = 'admin'),
      (SELECT ID FROM [dbo].[ITEM] WHERE TITLE = N'JR Farm seno z regratom 1 kg'),
      N'Zajčki ga obožujejo, seno je sveže in dišeče.', 'system', '2026-12-05', '2026-12-05', 'system'),
  (4, (SELECT ID FROM [dbo].[USER] WHERE USERNAME = 'mojca.kovac'),
      (SELECT ID FROM [dbo].[ITEM] WHERE TITLE = N'Vitakraft Kracker z medom'),
      N'Hrček je navdušen, malo dražje kot drugje.', 'system', '2026-12-06', '2026-12-06', 'system'),
  (2, (SELECT ID FROM [dbo].[USER] WHERE USERNAME = 'luka.horvat'),
      (SELECT ID FROM [dbo].[ITEM] WHERE TITLE = N'Trixie kletka za zajce 100 cm'),
      NULL, 'system', '2026-12-07', '2026-12-07', 'system');
