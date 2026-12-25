BEGIN TRANSACTION;
CREATE TABLE IF NOT EXISTS "category" (
	"id"	INTEGER NOT NULL,
	"category"	TEXT,
	PRIMARY KEY("id" AUTOINCREMENT)
);
CREATE TABLE IF NOT EXISTS "factory" (
	"id"	INTEGER NOT NULL,
	"factory"	TEXT,
	PRIMARY KEY("id" AUTOINCREMENT)
);
CREATE TABLE IF NOT EXISTS "order_positions" (
	"id"	INTEGER NOT NULL,
	"order_id"	INTEGER,
	"product_id"	INTEGER,
	"size_id"	INTEGER,
	"count"	INTEGER,
	"price_of_one"	REAL,
	PRIMARY KEY("id" AUTOINCREMENT),
	FOREIGN KEY("order_id") REFERENCES "orders"("id"),
	FOREIGN KEY("product_id") REFERENCES "products"("id"),
	FOREIGN KEY("size_id") REFERENCES "sizes"("id")
);
CREATE TABLE IF NOT EXISTS "orders" (
	"id"	INTEGER NOT NULL,
	"order_date"	TEXT,
	"user_id"	INTEGER,
	PRIMARY KEY("id" AUTOINCREMENT),
	FOREIGN KEY("user_id") REFERENCES "users"("id")
);
CREATE TABLE IF NOT EXISTS "products" (
	"id"	INTEGER NOT NULL,
	"category_id"	INTEGER,
	"subcategory_id"	INTEGER,
	"image"	TEXT,
	"product_name"	TEXT,
	"factory_id"	INTEGER,
	"description"	TEXT,
	"components"	TEXT,
	"price"	INTEGER,
	PRIMARY KEY("id" AUTOINCREMENT),
	FOREIGN KEY("category_id") REFERENCES "category"("id"),
	FOREIGN KEY("factory_id") REFERENCES "factory"("id"),
	FOREIGN KEY("subcategory_id") REFERENCES "subcategory"("id")
);
CREATE TABLE IF NOT EXISTS "roles" (
	"id"	INTEGER NOT NULL,
	"role"	TEXT,
	PRIMARY KEY("id" AUTOINCREMENT)
);
CREATE TABLE IF NOT EXISTS "sizes" (
	"id"	INTEGER NOT NULL,
	"size"	INTEGER,
	PRIMARY KEY("id" AUTOINCREMENT)
);
CREATE TABLE IF NOT EXISTS "stock_items" (
	"id"	INTEGER NOT NULL,
	"product_id"	INTEGER,
	"size_id"	INTEGER,
	"available_count"	INTEGER,
	PRIMARY KEY("id" AUTOINCREMENT),
	FOREIGN KEY("product_id") REFERENCES "products"("id"),
	FOREIGN KEY("size_id") REFERENCES "sizes"("id")
);
CREATE TABLE IF NOT EXISTS "subcategory" (
	"id"	INTEGER NOT NULL,
	"subcategory"	TEXT,
	PRIMARY KEY("id" AUTOINCREMENT)
);
CREATE TABLE IF NOT EXISTS "users" (
	"id"	INTEGER NOT NULL,
	"last_name"	TEXT,
	"first_name"	TEXT,
	"ser_name"	TEXT,
	"login"	TEXT,
	"role_id"	INTEGER,
	PRIMARY KEY("id" AUTOINCREMENT),
	FOREIGN KEY("role_id") REFERENCES "roles"("id")
);
INSERT INTO "category" VALUES (1,'Женская верхняя одежда');
INSERT INTO "category" VALUES (2,'Мужская верхняя одежда');
INSERT INTO "category" VALUES (3,'Детская верхняя одежда');
INSERT INTO "factory" VALUES (1,'Северная нить');
INSERT INTO "factory" VALUES (2,'Верхний ветер');
INSERT INTO "factory" VALUES (3,'Тканый берег');
INSERT INTO "factory" VALUES (4,'Рябиновый цех');
INSERT INTO "factory" VALUES (5,'Линия облаков');
INSERT INTO "factory" VALUES (6,'Яркий карман');
INSERT INTO "order_positions" VALUES (1,1001,1,3,1,12742.5);
INSERT INTO "order_positions" VALUES (2,1001,7,4,1,8242.5);
INSERT INTO "order_positions" VALUES (3,1001,23,14,2,6367.5);
INSERT INTO "order_positions" VALUES (4,1002,14,7,1,14242.5);
INSERT INTO "order_positions" VALUES (5,1002,27,13,1,2992.5);
INSERT INTO "order_positions" VALUES (6,1002,12,4,1,5617.5);
INSERT INTO "order_positions" VALUES (7,1003,4,3,1,13492.5);
INSERT INTO "order_positions" VALUES (8,1003,2,5,1,11617.5);
INSERT INTO "order_positions" VALUES (9,1003,25,15,1,5467.5);
INSERT INTO "order_positions" VALUES (10,1004,14,8,1,18990.0);
INSERT INTO "order_positions" VALUES (11,1004,16,6,1,12742.5);
INSERT INTO "order_positions" VALUES (12,1004,24,17,1,6742.5);
INSERT INTO "order_positions" VALUES (13,1005,5,4,1,11242.5);
INSERT INTO "order_positions" VALUES (14,1005,11,3,2,5992.5);
INSERT INTO "order_positions" VALUES (15,1005,28,18,1,3217.5);
INSERT INTO "order_positions" VALUES (16,1005,5,8,1,11242.5);
INSERT INTO "order_positions" VALUES (17,1006,8,4,1,6742.5);
INSERT INTO "order_positions" VALUES (18,1006,27,14,1,3990.0);
INSERT INTO "order_positions" VALUES (19,1006,1,5,1,16990.0);
INSERT INTO "order_positions" VALUES (20,1007,19,10,1,10867.5);
INSERT INTO "order_positions" VALUES (21,1007,17,7,1,11617.5);
INSERT INTO "order_positions" VALUES (22,1007,23,15,2,8490.0);
INSERT INTO "order_positions" VALUES (23,1008,22,6,1,5242.5);
INSERT INTO "order_positions" VALUES (24,1008,21,4,1,6217.5);
INSERT INTO "order_positions" VALUES (25,1008,30,21,1,4192.5);
INSERT INTO "order_positions" VALUES (26,1009,5,5,1,14990.0);
INSERT INTO "order_positions" VALUES (27,1009,31,22,1,3667.5);
INSERT INTO "order_positions" VALUES (28,1009,3,2,1,10117.5);
INSERT INTO "order_positions" VALUES (29,1009,19,7,1,9742.5);
INSERT INTO "order_positions" VALUES (30,1010,4,2,2,13492.5);
INSERT INTO "order_positions" VALUES (31,1010,13,3,1,4867.5);
INSERT INTO "order_positions" VALUES (32,1010,25,14,1,5467.5);
INSERT INTO "order_positions" VALUES (33,1011,29,16,1,3442.5);
INSERT INTO "orders" VALUES (1001,'2027-03-05',12);
INSERT INTO "orders" VALUES (1002,'2027-03-18',13);
INSERT INTO "orders" VALUES (1003,'2027-03-31',14);
INSERT INTO "orders" VALUES (1004,'2027-04-01',15);
INSERT INTO "orders" VALUES (1005,'2027-04-07',16);
INSERT INTO "orders" VALUES (1006,'2027-04-14',17);
INSERT INTO "orders" VALUES (1007,'2027-04-23',18);
INSERT INTO "orders" VALUES (1008,'2027-04-30',19);
INSERT INTO "orders" VALUES (1009,'2027-05-01',20);
INSERT INTO "orders" VALUES (1010,'2027-05-08',14);
INSERT INTO "orders" VALUES (1011,'2027-05-12',12);
INSERT INTO "products" VALUES (1,1,1,'IMG_W01.png','Пуховик «Зимний сад»',1,'Молочный удлинённый пуховик с высоким воротником и съёмным капюшоном.','Верх и подкладка: полиэстер 100%. Наполнитель: пух 80%, перо 20%.',16990);
INSERT INTO "products" VALUES (2,1,1,'IMG_W02.png','Пуховик «Тихий снег»',2,'Графитовый стёганый пуховик до колена со скрытой двусторонней молнией.','Верх и подкладка: полиэстер 100%. Наполнитель: пух 80%, перо 20%.',15490);
INSERT INTO "products" VALUES (3,1,1,'IMG_W03.png','Пуховик «Морошка»',4,'Терракотовый укороченный пуховик с объёмным воротником и боковыми карманами.','Верх и подкладка: полиэстер 100%. Наполнитель: пух 80%, перо 20%.',13490);
INSERT INTO "products" VALUES (4,1,2,'IMG_W04.png','Пальто «Старая набережная»',3,'Песочное двубортное пальто длины миди с лацканами и поясом.','Верх: шерсть 70%, полиэстер 30%. Подкладка: вискоза 55%, полиэстер 45%.',17990);
INSERT INTO "products" VALUES (5,1,2,'IMG_W05.png','Пальто «Синий туман»',5,'Пальто василькового цвета прямого кроя с потайной застёжкой.','Верх: шерсть 70%, полиэстер 30%. Подкладка: вискоза 55%, полиэстер 45%.',14990);
INSERT INTO "products" VALUES (6,1,2,'IMG_W06.png','Пальто «Каштан»',4,'Шоколадное пальто-халат со спущенным плечом и широким поясом.','Верх: шерсть 70%, полиэстер 30%. Подкладка: вискоза 55%, полиэстер 45%.',15990);
INSERT INTO "products" VALUES (7,1,3,'IMG_W07.png','Тренч «Апрельский ветер»',3,'Бежевый тренч с двойным рядом пуговиц, поясом и отлетной кокеткой.','Верх: хлопок 65%, полиэстер 35%. Подкладка: полиэстер 100%.',10990);
INSERT INTO "products" VALUES (8,1,3,'IMG_W08.png','Плащ «Мелкий дождь»',5,'Серо-голубой плащ с капюшоном и проклеенными швами на плечах.','Верх: нейлон 100% с полиуретановым покрытием. Подкладка: полиэстер 100%.',8990);
INSERT INTO "products" VALUES (9,1,4,'IMG_W09.png','Парка «Сосновый бор»',1,'Тёмно-зелёная утеплённая парка с кулиской на талии и клапанами карманов.','Верх: хлопок 65%, полиэстер 35%. Подкладка и утеплитель: полиэстер 100%.',12990);
INSERT INTO "products" VALUES (10,1,4,'IMG_W10.png','Парка «Дальний склон»',2,'Удлинённая парка лилового цвета с ветрозащитной планкой и трикотажными манжетами.','Верх: хлопок 65%, полиэстер 35%. Подкладка и утеплитель: полиэстер 100%.',13990);
INSERT INTO "products" VALUES (11,1,5,'IMG_W11.png','Куртка «Первый иней»',4,'Светло-серая стёганая куртка с воротником-стойкой и тонким утеплителем.','Верх: полиэстер 100%. Подкладка: нейлон 100%. Утеплитель: полиэстер 100%.',7990);
INSERT INTO "products" VALUES (12,1,5,'IMG_W12.png','Куртка «Переулок»',3,'Индиговая куртка из плотного хлопка с накладными нагрудными карманами.','Верх: хлопок 98%, эластан 2%. Подкладка: полиэстер 100%.',7490);
INSERT INTO "products" VALUES (13,1,5,NULL,'Куртка «Белая чайка»',5,'Молочная лёгкая куртка с резинкой по низу и карманами на молнии.','Верх: полиэстер 100%. Подкладка: полиэстер 100%.',6490);
INSERT INTO "products" VALUES (14,2,1,'IMG_M01.png','Пуховик «Полярная станция»',1,'Чёрный удлинённый пуховик с регулируемым капюшоном и крупными карманами.','Верх и подкладка: полиэстер 100%. Наполнитель: пух 80%, перо 20%.',18990);
INSERT INTO "products" VALUES (15,2,1,'IMG_M02.png','Пуховик «Тёмный лёд»',2,'Тёмно-синий пуховик прямого кроя с высоким воротником и эластичными манжетами.','Верх и подкладка: полиэстер 100%. Наполнитель: пух 80%, перо 20%.',16490);
INSERT INTO "products" VALUES (16,2,2,'IMG_M03.png','Пальто «Старый мост»',3,'Графитовое однобортное пальто с отложным воротником и шлицей сзади.','Верх: шерсть 70%, полиэстер 30%. Подкладка: вискоза 55%, полиэстер 45%.',16990);
INSERT INTO "products" VALUES (17,2,2,'IMG_M04.png','Пальто «Охра»',4,'Короткое двубортное пальто тёплого коричневого цвета с широкими лацканами.','Верх: шерсть 70%, полиэстер 30%. Подкладка: вискоза 55%, полиэстер 45%.',15490);
INSERT INTO "products" VALUES (18,2,4,'IMG_M05.png','Парка «Таёжный тракт»',1,'Оливковая зимняя парка с регулируемой талией и четырьмя карманами.','Верх: хлопок 65%, полиэстер 35%. Подкладка и утеплитель: полиэстер 100%.',14990);
INSERT INTO "products" VALUES (19,2,4,'IMG_M06.png','Парка «Дальний рейс»',2,'Тёмно-серая утеплённая парка с удлинённой спинкой и съёмным капюшоном.','Верх: хлопок 65%, полиэстер 35%. Подкладка и утеплитель: полиэстер 100%.',14490);
INSERT INTO "products" VALUES (20,2,3,'IMG_M07.png','Плащ «Городской дождь»',5,'Тёмно-синий плащ до колена с закрытой молнией и глубоким капюшоном.','Верх: нейлон 100% с полиуретановым покрытием. Подкладка: полиэстер 100%.',9990);
INSERT INTO "products" VALUES (21,2,5,'IMG_M08.png','Куртка «Гавань»',3,'Коричневая хлопковая куртка с отложным воротником и внутренним карманом.','Верх: хлопок 98%, эластан 2%. Подкладка: полиэстер 100%.',8290);
INSERT INTO "products" VALUES (22,2,5,'IMG_M09.png','Куртка «Встречный ветер»',2,'Графитовая лёгкая куртка на молнии со стойкой и регулировкой низа.','Верх: полиэстер 100%. Подкладка: полиэстер 100%.',6990);
INSERT INTO "products" VALUES (23,3,1,'IMG_K01.png','Пуховик «Снежный фонарь»',6,'Жёлтый пуховик со съёмным капюшоном и светоотражателями на рукавах.','Верх и подкладка: полиэстер 100%. Наполнитель: пух 80%, перо 20%.',8490);
INSERT INTO "products" VALUES (24,3,1,'IMG_K02.png','Пуховик «Черничный лёд»',1,'Фиолетовый удлинённый пуховик с трикотажными манжетами и высоким воротником.','Верх и подкладка: полиэстер 100%. Наполнитель: пух 80%, перо 20%.',8990);
INSERT INTO "products" VALUES (25,3,4,'IMG_K03.png','Парка «Лесная тропа»',6,'Зелёная утеплённая парка с кулиской и карманами на кнопках.','Верх: хлопок 65%, полиэстер 35%. Подкладка и утеплитель: полиэстер 100%.',7290);
INSERT INTO "products" VALUES (26,3,4,'IMG_K04.png','Парка «Красный клён»',4,'Бордовая парка с капюшоном и светоотражающей полосой на спинке.','Верх: хлопок 65%, полиэстер 35%. Подкладка и утеплитель: полиэстер 100%.',7690);
INSERT INTO "products" VALUES (27,3,3,'IMG_K05.png','Дождевик «Лужи»',6,'Ярко-синий непромокаемый плащ с капюшоном, кнопками и клапаном на спинке.','Верх: нейлон 100% с полиуретановым покрытием. Подкладка: полиэстер 100%.',3990);
INSERT INTO "products" VALUES (28,3,3,'IMG_K06.png','Дождевик «Капля»',5,'Мятный непромокаемый плащ с удлинённой спинкой и карманами под клапанами.','Верх: нейлон 100% с полиуретановым покрытием. Подкладка: полиэстер 100%.',4290);
INSERT INTO "products" VALUES (29,3,5,'IMG_K07.png','Куртка «Бумажный змей»',6,'Лёгкая двухцветная куртка с бирюзовым верхом, серым низом и капюшоном.','Верх: полиэстер 100%. Подкладка: полиэстер 100%.',4590);
INSERT INTO "products" VALUES (30,3,5,'IMG_K08.png','Куртка «Рыжий ёж»',4,'Оранжевая стёганая куртка с тонким утеплителем и молнией до подбородка.','Верх: полиэстер 100%. Подкладка: нейлон 100%. Утеплитель: полиэстер 100%.',5590);
INSERT INTO "products" VALUES (31,3,5,NULL,'Куртка «Синяя птица»',5,'Лёгкая куртка небесно-голубого цвета с эластичными манжетами.','Верх: полиэстер 100%. Подкладка: полиэстер 100%.',4890);
INSERT INTO "roles" VALUES (1,'Администратор');
INSERT INTO "roles" VALUES (2,'Менеджер');
INSERT INTO "roles" VALUES (3,'Авторизованный пользователь');
INSERT INTO "sizes" VALUES (1,40);
INSERT INTO "sizes" VALUES (2,42);
INSERT INTO "sizes" VALUES (3,44);
INSERT INTO "sizes" VALUES (4,46);
INSERT INTO "sizes" VALUES (5,48);
INSERT INTO "sizes" VALUES (6,50);
INSERT INTO "sizes" VALUES (7,52);
INSERT INTO "sizes" VALUES (8,54);
INSERT INTO "sizes" VALUES (9,56);
INSERT INTO "sizes" VALUES (10,58);
INSERT INTO "sizes" VALUES (11,60);
INSERT INTO "sizes" VALUES (12,98);
INSERT INTO "sizes" VALUES (13,104);
INSERT INTO "sizes" VALUES (14,110);
INSERT INTO "sizes" VALUES (15,116);
INSERT INTO "sizes" VALUES (16,122);
INSERT INTO "sizes" VALUES (17,128);
INSERT INTO "sizes" VALUES (18,134);
INSERT INTO "sizes" VALUES (19,140);
INSERT INTO "sizes" VALUES (20,146);
INSERT INTO "sizes" VALUES (21,152);
INSERT INTO "sizes" VALUES (22,158);
INSERT INTO "sizes" VALUES (23,164);
INSERT INTO "stock_items" VALUES (1,1,2,5);
INSERT INTO "stock_items" VALUES (2,1,3,8);
INSERT INTO "stock_items" VALUES (3,1,4,7);
INSERT INTO "stock_items" VALUES (4,1,5,3);
INSERT INTO "stock_items" VALUES (5,2,3,0);
INSERT INTO "stock_items" VALUES (6,2,4,1);
INSERT INTO "stock_items" VALUES (7,2,5,2);
INSERT INTO "stock_items" VALUES (8,3,1,1);
INSERT INTO "stock_items" VALUES (9,3,2,2);
INSERT INTO "stock_items" VALUES (10,3,3,1);
INSERT INTO "stock_items" VALUES (11,4,2,2);
INSERT INTO "stock_items" VALUES (12,4,3,3);
INSERT INTO "stock_items" VALUES (13,4,4,0);
INSERT INTO "stock_items" VALUES (14,5,3,1);
INSERT INTO "stock_items" VALUES (15,5,4,2);
INSERT INTO "stock_items" VALUES (16,5,5,3);
INSERT INTO "stock_items" VALUES (17,6,4,0);
INSERT INTO "stock_items" VALUES (18,6,5,0);
INSERT INTO "stock_items" VALUES (19,7,3,0);
INSERT INTO "stock_items" VALUES (20,7,4,1);
INSERT INTO "stock_items" VALUES (21,8,4,2);
INSERT INTO "stock_items" VALUES (22,8,5,0);
INSERT INTO "stock_items" VALUES (23,9,3,6);
INSERT INTO "stock_items" VALUES (24,9,4,9);
INSERT INTO "stock_items" VALUES (25,9,5,4);
INSERT INTO "stock_items" VALUES (26,9,6,3);
INSERT INTO "stock_items" VALUES (27,10,4,3);
INSERT INTO "stock_items" VALUES (28,10,5,6);
INSERT INTO "stock_items" VALUES (29,10,6,4);
INSERT INTO "stock_items" VALUES (30,11,2,6);
INSERT INTO "stock_items" VALUES (31,11,3,12);
INSERT INTO "stock_items" VALUES (32,11,4,8);
INSERT INTO "stock_items" VALUES (33,12,3,7);
INSERT INTO "stock_items" VALUES (34,12,4,8);
INSERT INTO "stock_items" VALUES (35,12,5,5);
INSERT INTO "stock_items" VALUES (36,13,2,4);
INSERT INTO "stock_items" VALUES (37,13,3,6);
INSERT INTO "stock_items" VALUES (38,13,4,3);
INSERT INTO "stock_items" VALUES (39,14,6,4);
INSERT INTO "stock_items" VALUES (40,14,7,7);
INSERT INTO "stock_items" VALUES (41,14,8,6);
INSERT INTO "stock_items" VALUES (42,14,9,2);
INSERT INTO "stock_items" VALUES (43,15,5,0);
INSERT INTO "stock_items" VALUES (44,15,6,2);
INSERT INTO "stock_items" VALUES (45,15,7,1);
INSERT INTO "stock_items" VALUES (46,16,5,3);
INSERT INTO "stock_items" VALUES (47,16,6,4);
INSERT INTO "stock_items" VALUES (48,16,7,2);
INSERT INTO "stock_items" VALUES (49,17,6,2);
INSERT INTO "stock_items" VALUES (50,17,7,1);
INSERT INTO "stock_items" VALUES (51,17,8,2);
INSERT INTO "stock_items" VALUES (52,18,6,7);
INSERT INTO "stock_items" VALUES (53,18,7,9);
INSERT INTO "stock_items" VALUES (54,18,8,6);
INSERT INTO "stock_items" VALUES (55,19,9,5);
INSERT INTO "stock_items" VALUES (56,19,10,8);
INSERT INTO "stock_items" VALUES (57,19,11,4);
INSERT INTO "stock_items" VALUES (58,20,5,0);
INSERT INTO "stock_items" VALUES (59,20,6,4);
INSERT INTO "stock_items" VALUES (60,21,4,2);
INSERT INTO "stock_items" VALUES (61,21,5,4);
INSERT INTO "stock_items" VALUES (62,21,6,7);
INSERT INTO "stock_items" VALUES (63,22,5,6);
INSERT INTO "stock_items" VALUES (64,22,6,10);
INSERT INTO "stock_items" VALUES (65,22,7,4);
INSERT INTO "stock_items" VALUES (66,23,13,4);
INSERT INTO "stock_items" VALUES (67,23,14,7);
INSERT INTO "stock_items" VALUES (68,23,15,9);
INSERT INTO "stock_items" VALUES (69,23,16,6);
INSERT INTO "stock_items" VALUES (70,24,16,1);
INSERT INTO "stock_items" VALUES (71,24,17,1);
INSERT INTO "stock_items" VALUES (72,24,18,0);
INSERT INTO "stock_items" VALUES (73,25,14,5);
INSERT INTO "stock_items" VALUES (74,25,15,7);
INSERT INTO "stock_items" VALUES (75,25,16,3);
INSERT INTO "stock_items" VALUES (76,26,18,1);
INSERT INTO "stock_items" VALUES (77,26,19,2);
INSERT INTO "stock_items" VALUES (78,27,12,4);
INSERT INTO "stock_items" VALUES (79,27,13,6);
INSERT INTO "stock_items" VALUES (80,27,14,8);
INSERT INTO "stock_items" VALUES (81,28,17,5);
INSERT INTO "stock_items" VALUES (82,28,18,9);
INSERT INTO "stock_items" VALUES (83,28,19,6);
INSERT INTO "stock_items" VALUES (84,29,15,5);
INSERT INTO "stock_items" VALUES (85,29,16,9);
INSERT INTO "stock_items" VALUES (86,29,17,7);
INSERT INTO "stock_items" VALUES (87,30,20,3);
INSERT INTO "stock_items" VALUES (88,30,21,8);
INSERT INTO "stock_items" VALUES (89,30,22,5);
INSERT INTO "stock_items" VALUES (90,31,21,0);
INSERT INTO "stock_items" VALUES (91,31,22,1);
INSERT INTO "stock_items" VALUES (92,31,23,2);
INSERT INTO "subcategory" VALUES (1,'Пуховики');
INSERT INTO "subcategory" VALUES (2,'Пальто');
INSERT INTO "subcategory" VALUES (3,'Плащи');
INSERT INTO "subcategory" VALUES (4,'Парки');
INSERT INTO "subcategory" VALUES (5,'Куртки');
INSERT INTO "users" VALUES (1,'Платонова','Марина','Евгеньевна','mplatonova',1);
INSERT INTO "users" VALUES (2,'Корнеев','Арсений','Львович','akorneev',1);
INSERT INTO "users" VALUES (3,'Синицына','Дарья','Андреевна','dsinitsyna',1);
INSERT INTO "users" VALUES (4,'Рогов','Павел','Денисович','progov',1);
INSERT INTO "users" VALUES (5,'Филатова','Кира','Сергеевна','kfilatova',2);
INSERT INTO "users" VALUES (6,'Сафронов','Ярослав','Олегович','ysafronov',2);
INSERT INTO "users" VALUES (7,'Маслова','Олеся','Викторовна','omaslova',2);
INSERT INTO "users" VALUES (8,'Зорин','Денис','Аркадьевич','dzorin',2);
INSERT INTO "users" VALUES (9,'Лапшина','Арина','Ильинична','alapshina',2);
INSERT INTO "users" VALUES (10,'Буров','Леонид','Игоревич','lburov',2);
INSERT INTO "users" VALUES (11,'Галкина','Нина','Алексеевна','ngalkina',2);
INSERT INTO "users" VALUES (12,'Елизарова','Софья','Матвеевна','selizarova',3);
INSERT INTO "users" VALUES (13,'Власов','Кирилл','Валерьевич','kvlasov',3);
INSERT INTO "users" VALUES (14,'Мельникова','Полина','Степановна','pmelnikova',3);
INSERT INTO "users" VALUES (15,'Лебедев','Роман','Григорьевич','rlebedev',3);
INSERT INTO "users" VALUES (16,'Белова','Алиса','Ильинична','abelova',3);
INSERT INTO "users" VALUES (17,'Юдина','Вероника','Максимовна','vyudina',3);
INSERT INTO "users" VALUES (18,'Власов','Константин','Павлович','kvlasov2',3);
INSERT INTO "users" VALUES (19,'Селиванов','Михаил','Дмитриевич','mselivanov',3);
INSERT INTO "users" VALUES (20,'Барсукова','Инга','Романовна','ibarsukova',3);
COMMIT;
