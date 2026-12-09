USE [DB_Marketplace_ZhalyukPolina];
GO
IF NOT EXISTS (SELECT 1 FROM dbo.Category WHERE Name=N'Куклы Monster High') INSERT dbo.Category(Name,ParentID) VALUES(N'Куклы Monster High',NULL);
IF NOT EXISTS (SELECT 1 FROM dbo.Category WHERE Name=N'Манхвы') INSERT dbo.Category(Name,ParentID) VALUES(N'Манхвы',NULL);
IF NOT EXISTS (SELECT 1 FROM dbo.Category WHERE Name=N'Женские пижамы') INSERT dbo.Category(Name,ParentID) VALUES(N'Женские пижамы',NULL);
GO
DECLARE @Dolls INT=(SELECT TOP 1 ID FROM dbo.Category WHERE Name=N'Куклы Monster High');
DECLARE @Comics INT=(SELECT TOP 1 ID FROM dbo.Category WHERE Name=N'Манхвы');
DECLARE @Sleep INT=(SELECT TOP 1 ID FROM dbo.Category WHERE Name=N'Женские пижамы');
DECLARE @Seller INT=(SELECT TOP 1 ID FROM dbo.[User] WHERE RoleID=(SELECT ID FROM dbo.Role WHERE Name=N'Seller') ORDER BY ID);
IF @Seller IS NULL BEGIN RAISERROR(N'Сначала создайте пользователя-продавца.',16,1); RETURN; END;
IF NOT EXISTS(SELECT 1 FROM dbo.Product WHERE Name=N'Кукла Monster High Draculaura') INSERT dbo.Product(Name,Description,Price,Quantity,CategoryID,SellerID,Photo,CreatedAt) VALUES(N'Кукла Monster High Draculaura',N'Коллекционная кукла в фирменном образе.',5490,8,@Dolls,@Seller,NULL,GETDATE());
IF NOT EXISTS(SELECT 1 FROM dbo.Product WHERE Name=N'Кукла Monster High Clawdeen') INSERT dbo.Product(Name,Description,Price,Quantity,CategoryID,SellerID,Photo,CreatedAt) VALUES(N'Кукла Monster High Clawdeen',N'Кукла для коллекции и сюжетных игр.',5290,6,@Dolls,@Seller,NULL,GETDATE());
IF NOT EXISTS(SELECT 1 FROM dbo.Product WHERE Name=N'Кукла Monster High Frankie') INSERT dbo.Product(Name,Description,Price,Quantity,CategoryID,SellerID,Photo,CreatedAt) VALUES(N'Кукла Monster High Frankie',N'Коллекционная кукла Monster High.',5190,5,@Dolls,@Seller,NULL,GETDATE());
IF NOT EXISTS(SELECT 1 FROM dbo.Product WHERE Name=N'Манхва «Истинная красота»') INSERT dbo.Product(Name,Description,Price,Quantity,CategoryID,SellerID,Photo,CreatedAt) VALUES(N'Манхва «Истинная красота»',N'Романтическая история в печатном формате.',990,10,@Comics,@Seller,NULL,GETDATE());
IF NOT EXISTS(SELECT 1 FROM dbo.Product WHERE Name=N'Манхва «Однажды я стала принцессой»') INSERT dbo.Product(Name,Description,Price,Quantity,CategoryID,SellerID,Photo,CreatedAt) VALUES(N'Манхва «Однажды я стала принцессой»',N'Фэнтези-история. Уточняйте наличие тома.',1390,7,@Comics,@Seller,NULL,GETDATE());
IF NOT EXISTS(SELECT 1 FROM dbo.Product WHERE Name=N'Пижама хлопковая Pink Clouds') INSERT dbo.Product(Name,Description,Price,Quantity,CategoryID,SellerID,Photo,CreatedAt) VALUES(N'Пижама хлопковая Pink Clouds',N'Мягкий комплект для сна. Размеры уточняйте у продавца.',2490,14,@Sleep,@Seller,NULL,GETDATE());
IF NOT EXISTS(SELECT 1 FROM dbo.Product WHERE Name=N'Пижама сатиновая Rose') INSERT dbo.Product(Name,Description,Price,Quantity,CategoryID,SellerID,Photo,CreatedAt) VALUES(N'Пижама сатиновая Rose',N'Комплект из рубашки и брюк.',3290,9,@Sleep,@Seller,NULL,GETDATE());
IF NOT EXISTS(SELECT 1 FROM dbo.Product WHERE Name=N'Пижама с принтом сердечки') INSERT dbo.Product(Name,Description,Price,Quantity,CategoryID,SellerID,Photo,CreatedAt) VALUES(N'Пижама с принтом сердечки',N'Уютный комплект для дома и сна.',2190,11,@Sleep,@Seller,NULL,GETDATE());
GO
