-- 4_images.sql: slike izdelkov (ITEM.IMAGE), logotipi znamk (BRAND.LOGO) in slike poslovalnic (SHOP.IMAGE).
-- Slike se berejo iz /images/<tabela>/<ime zapisa>.png. To je absolutna pot, kot jo vidi SQL Server
-- (mapa srv/scripts/sql/images je priklopljena v sqlserver kontejner, glej docker-compose).
-- Ime datoteke brez .png = NAME (BRAND, SHOP) oz. TITLE (ITEM); zamenjava slike = prepis datoteke z istim imenom.
-- Zaženi v bazi [eshop] PO 1_structure, 2_data in 3_mock_data.

USE [eshop];

-- ===== LOGOTIPI (BRAND) =====
UPDATE [dbo].[BRAND] SET [LOGO] = (SELECT BulkColumn FROM OPENROWSET(BULK N'/images/brands/Vitakraft.png', SINGLE_BLOB) AS f) WHERE [NAME] = N'Vitakraft';
UPDATE [dbo].[BRAND] SET [LOGO] = (SELECT BulkColumn FROM OPENROWSET(BULK N'/images/brands/Versele-Laga.png', SINGLE_BLOB) AS f) WHERE [NAME] = N'Versele-Laga';
UPDATE [dbo].[BRAND] SET [LOGO] = (SELECT BulkColumn FROM OPENROWSET(BULK N'/images/brands/JR Farm.png', SINGLE_BLOB) AS f) WHERE [NAME] = N'JR Farm';
UPDATE [dbo].[BRAND] SET [LOGO] = (SELECT BulkColumn FROM OPENROWSET(BULK N'/images/brands/Trixie.png', SINGLE_BLOB) AS f) WHERE [NAME] = N'Trixie';

-- ===== IZDELKI (ITEM) =====
UPDATE [dbo].[ITEM] SET [IMAGE] = (SELECT BulkColumn FROM OPENROWSET(BULK N'/images/items/JR Farm seno z regratom 1 kg.png', SINGLE_BLOB) AS f) WHERE [TITLE] = N'JR Farm seno z regratom 1 kg';
UPDATE [dbo].[ITEM] SET [IMAGE] = (SELECT BulkColumn FROM OPENROWSET(BULK N'/images/items/Vitakraft Kracker z medom.png', SINGLE_BLOB) AS f) WHERE [TITLE] = N'Vitakraft Kracker z medom';
UPDATE [dbo].[ITEM] SET [IMAGE] = (SELECT BulkColumn FROM OPENROWSET(BULK N'/images/items/Versele-Laga Cuni Nature 1,5 kg.png', SINGLE_BLOB) AS f) WHERE [TITLE] = N'Versele-Laga Cuni Nature 1,5 kg';
UPDATE [dbo].[ITEM] SET [IMAGE] = (SELECT BulkColumn FROM OPENROWSET(BULK N'/images/items/Trixie kletka za zajce 100 cm.png', SINGLE_BLOB) AS f) WHERE [TITLE] = N'Trixie kletka za zajce 100 cm';
UPDATE [dbo].[ITEM] SET [IMAGE] = (SELECT BulkColumn FROM OPENROWSET(BULK N'/images/items/Vitakraft Menu Vital za zajce 1 kg.png', SINGLE_BLOB) AS f) WHERE [TITLE] = N'Vitakraft Menu Vital za zajce 1 kg';
UPDATE [dbo].[ITEM] SET [IMAGE] = (SELECT BulkColumn FROM OPENROWSET(BULK N'/images/items/Versele-Laga Cavia Complete 1,75 kg.png', SINGLE_BLOB) AS f) WHERE [TITLE] = N'Versele-Laga Cavia Complete 1,75 kg';
UPDATE [dbo].[ITEM] SET [IMAGE] = (SELECT BulkColumn FROM OPENROWSET(BULK N'/images/items/Versele-Laga Crispy Muesli za hrčke 1 kg.png', SINGLE_BLOB) AS f) WHERE [TITLE] = N'Versele-Laga Crispy Muesli za hrčke 1 kg';
UPDATE [dbo].[ITEM] SET [IMAGE] = (SELECT BulkColumn FROM OPENROWSET(BULK N'/images/items/JR Farm seno z ognjičem 500 g.png', SINGLE_BLOB) AS f) WHERE [TITLE] = N'JR Farm seno z ognjičem 500 g';
UPDATE [dbo].[ITEM] SET [IMAGE] = (SELECT BulkColumn FROM OPENROWSET(BULK N'/images/items/Vitakraft Drops z jogurtom 75 g.png', SINGLE_BLOB) AS f) WHERE [TITLE] = N'Vitakraft Drops z jogurtom 75 g';
UPDATE [dbo].[ITEM] SET [IMAGE] = (SELECT BulkColumn FROM OPENROWSET(BULK N'/images/items/JR Farm korenčkov čips 125 g.png', SINGLE_BLOB) AS f) WHERE [TITLE] = N'JR Farm korenčkov čips 125 g';
UPDATE [dbo].[ITEM] SET [IMAGE] = (SELECT BulkColumn FROM OPENROWSET(BULK N'/images/items/Trixie vrbove palčke za glodanje, 3 kos.png', SINGLE_BLOB) AS f) WHERE [TITLE] = N'Trixie vrbove palčke za glodanje, 3 kos';
UPDATE [dbo].[ITEM] SET [IMAGE] = (SELECT BulkColumn FROM OPENROWSET(BULK N'/images/items/Trixie kletka za hrčke 50 cm.png', SINGLE_BLOB) AS f) WHERE [TITLE] = N'Trixie kletka za hrčke 50 cm';
UPDATE [dbo].[ITEM] SET [IMAGE] = (SELECT BulkColumn FROM OPENROWSET(BULK N'/images/items/Trixie lesena hišica za hrčke.png', SINGLE_BLOB) AS f) WHERE [TITLE] = N'Trixie lesena hišica za hrčke';
UPDATE [dbo].[ITEM] SET [IMAGE] = (SELECT BulkColumn FROM OPENROWSET(BULK N'/images/items/Vitakraft kletka za morske prašičke 120 cm.png', SINGLE_BLOB) AS f) WHERE [TITLE] = N'Vitakraft kletka za morske prašičke 120 cm';
UPDATE [dbo].[ITEM] SET [IMAGE] = (SELECT BulkColumn FROM OPENROWSET(BULK N'/images/items/Versele-Laga Opti Life za odrasle pse 2,5 kg.png', SINGLE_BLOB) AS f) WHERE [TITLE] = N'Versele-Laga Opti Life za odrasle pse 2,5 kg';
UPDATE [dbo].[ITEM] SET [IMAGE] = (SELECT BulkColumn FROM OPENROWSET(BULK N'/images/items/Versele-Laga Opti Life za odrasle mačke 1 kg.png', SINGLE_BLOB) AS f) WHERE [TITLE] = N'Versele-Laga Opti Life za odrasle mačke 1 kg';
UPDATE [dbo].[ITEM] SET [IMAGE] = (SELECT BulkColumn FROM OPENROWSET(BULK N'/images/items/Vitakraft Beef Stick za pse, 12 kos.png', SINGLE_BLOB) AS f) WHERE [TITLE] = N'Vitakraft Beef Stick za pse, 12 kos';
UPDATE [dbo].[ITEM] SET [IMAGE] = (SELECT BulkColumn FROM OPENROWSET(BULK N'/images/items/Vitakraft Cat Stick s piščancem, 6 kos.png', SINGLE_BLOB) AS f) WHERE [TITLE] = N'Vitakraft Cat Stick s piščancem, 6 kos';
UPDATE [dbo].[ITEM] SET [IMAGE] = (SELECT BulkColumn FROM OPENROWSET(BULK N'/images/items/Trixie povodec za pse 2 m.png', SINGLE_BLOB) AS f) WHERE [TITLE] = N'Trixie povodec za pse 2 m';
UPDATE [dbo].[ITEM] SET [IMAGE] = (SELECT BulkColumn FROM OPENROWSET(BULK N'/images/items/Trixie praskalnik za mačke 60 cm.png', SINGLE_BLOB) AS f) WHERE [TITLE] = N'Trixie praskalnik za mačke 60 cm';
UPDATE [dbo].[ITEM] SET [IMAGE] = (SELECT BulkColumn FROM OPENROWSET(BULK N'/images/items/Trixie gumijasta žoga za pse 6 cm.png', SINGLE_BLOB) AS f) WHERE [TITLE] = N'Trixie gumijasta žoga za pse 6 cm';
UPDATE [dbo].[ITEM] SET [IMAGE] = (SELECT BulkColumn FROM OPENROWSET(BULK N'/images/items/Trixie skledica iz nerjavnega jekla 0,75 l.png', SINGLE_BLOB) AS f) WHERE [TITLE] = N'Trixie skledica iz nerjavnega jekla 0,75 l';
UPDATE [dbo].[ITEM] SET [IMAGE] = (SELECT BulkColumn FROM OPENROWSET(BULK N'/images/items/JR Farm travniško seno za konje 15 kg.png', SINGLE_BLOB) AS f) WHERE [TITLE] = N'JR Farm travniško seno za konje 15 kg';
UPDATE [dbo].[ITEM] SET [IMAGE] = (SELECT BulkColumn FROM OPENROWSET(BULK N'/images/items/Versele-Laga müsli za konje 15 kg.png', SINGLE_BLOB) AS f) WHERE [TITLE] = N'Versele-Laga müsli za konje 15 kg';
UPDATE [dbo].[ITEM] SET [IMAGE] = (SELECT BulkColumn FROM OPENROWSET(BULK N'/images/items/Vitakraft priboljški za konje z jabolkom 1 kg.png', SINGLE_BLOB) AS f) WHERE [TITLE] = N'Vitakraft priboljški za konje z jabolkom 1 kg';
UPDATE [dbo].[ITEM] SET [IMAGE] = (SELECT BulkColumn FROM OPENROWSET(BULK N'/images/items/JR Farm korenčkovi koščki za konje 1 kg.png', SINGLE_BLOB) AS f) WHERE [TITLE] = N'JR Farm korenčkovi koščki za konje 1 kg';
UPDATE [dbo].[ITEM] SET [IMAGE] = (SELECT BulkColumn FROM OPENROWSET(BULK N'/images/items/Trixie solni kamen za konje 2 kg.png', SINGLE_BLOB) AS f) WHERE [TITLE] = N'Trixie solni kamen za konje 2 kg';
UPDATE [dbo].[ITEM] SET [IMAGE] = (SELECT BulkColumn FROM OPENROWSET(BULK N'/images/items/Trixie krtača za konje.png', SINGLE_BLOB) AS f) WHERE [TITLE] = N'Trixie krtača za konje';
UPDATE [dbo].[ITEM] SET [IMAGE] = (SELECT BulkColumn FROM OPENROWSET(BULK N'/images/items/Trixie glavnik za grivo in rep.png', SINGLE_BLOB) AS f) WHERE [TITLE] = N'Trixie glavnik za grivo in rep';
UPDATE [dbo].[ITEM] SET [IMAGE] = (SELECT BulkColumn FROM OPENROWSET(BULK N'/images/items/Trixie vodilna vrv za konje 2,5 m.png', SINGLE_BLOB) AS f) WHERE [TITLE] = N'Trixie vodilna vrv za konje 2,5 m';

-- ===== POSLOVALNICE (SHOP) =====
UPDATE [dbo].[SHOP] SET [IMAGE] = (SELECT BulkColumn FROM OPENROWSET(BULK N'/images/shops/Taček BTC Ljubljana.png', SINGLE_BLOB) AS f) WHERE [NAME] = N'Taček BTC Ljubljana';
UPDATE [dbo].[SHOP] SET [IMAGE] = (SELECT BulkColumn FROM OPENROWSET(BULK N'/images/shops/Taček Europark Maribor.png', SINGLE_BLOB) AS f) WHERE [NAME] = N'Taček Europark Maribor';
UPDATE [dbo].[SHOP] SET [IMAGE] = (SELECT BulkColumn FROM OPENROWSET(BULK N'/images/shops/Taček Qlandia Novo mesto.png', SINGLE_BLOB) AS f) WHERE [NAME] = N'Taček Qlandia Novo mesto';
