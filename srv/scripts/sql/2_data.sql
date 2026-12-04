USE [eshop];

-- ---------------------------------------------------------------------------
-- ORDER_STATUS
-- ---------------------------------------------------------------------------
INSERT INTO [dbo].[ORDER_STATUS] ([CODE], [NAME_EN], [NAME_SL], [NAME_DE], [HTML_COLOR_CODE], [LAST_MODIFIED_BY], [LAST_MODIFIED_DATE], [CREATED_DATE], [CREATED_BY])
VALUES
  ('PENDING',   'Pending',   'V obdelavi', 'In Bearbeitung', '#F0AD4E', 'system', '2026-12-03', '2026-12-03', 'system'),
  ('DELIVERED', 'Delivered', 'Dostavljeno', 'Zugestellt',    '#28A745', 'system', '2026-12-03', '2026-12-03', 'system'),
  ('CANCELLED', 'Cancelled', 'Preklicano',  'Storniert',     '#DC3545', 'system', '2026-12-03', '2026-12-03', 'system');
