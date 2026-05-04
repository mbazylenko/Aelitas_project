-- MySQL dump 10.13  Distrib 8.0.42, for Win64 (x86_64)
--
-- Host: cfif31.ru    Database: ISPr25-21_ZhabolbaevaAK_ekz_modul
-- ------------------------------------------------------
-- Server version	8.0.45-0ubuntu0.24.04.1

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!50503 SET NAMES utf8 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Table structure for table `category`
--

DROP TABLE IF EXISTS `category`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `category` (
  `idcategory` int NOT NULL AUTO_INCREMENT,
  `name` varchar(45) DEFAULT NULL,
  PRIMARY KEY (`idcategory`)
) ENGINE=InnoDB AUTO_INCREMENT=14 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `category`
--

LOCK TABLES `category` WRITE;
/*!40000 ALTER TABLE `category` DISABLE KEYS */;
INSERT INTO `category` VALUES (1,'Мячи'),(2,'Обувь'),(3,'Тренажеры'),(4,'Лыжный спорт'),(5,'Экипировка'),(6,'Силовые'),(7,'Кардио'),(8,'Туризм'),(9,'Одежда'),(10,'Единоборства'),(11,'Теннис'),(12,'Плавание'),(13,'Фитнес');
/*!40000 ALTER TABLE `category` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `client`
--

DROP TABLE IF EXISTS `client`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `client` (
  `idclient` int NOT NULL AUTO_INCREMENT,
  `login` varchar(45) NOT NULL,
  `password` varchar(45) NOT NULL,
  `full_name` varchar(45) NOT NULL,
  `role_id` int NOT NULL,
  `email` varchar(45) NOT NULL,
  `phone` varchar(45) NOT NULL,
  PRIMARY KEY (`idclient`),
  KEY `client_role_idx` (`role_id`),
  CONSTRAINT `client_role` FOREIGN KEY (`role_id`) REFERENCES `role` (`idrole`)
) ENGINE=InnoDB AUTO_INCREMENT=31 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `client`
--

LOCK TABLES `client` WRITE;
/*!40000 ALTER TABLE `client` DISABLE KEYS */;
INSERT INTO `client` VALUES (1,'client_001','hash45678','Сидоров Алексей Михайлович',3,'sidorov@mail.ru','89110001122'),(2,'client_002','hash56789','Кузнецова Елена Владимировна',3,'kuz_el@ya.ru','89120002233'),(3,'client_003','hash67890','Попов Дмитрий Николаевич',3,'popov_d@gmail.com','89140004455'),(4,'client_004','hash78901','Васильева Мария Александровна',3,'vasya_m@mail.ru','89150005566'),(5,'client_005','hash89012','Соколов Максим Андреевич',3,'sokol_max@ya.ru','89160006688'),(6,'client_006','hash90123','Михайлова Дарья Юрьевна',3,'mikh_d@gmail.com','89180008888'),(7,'client_007','hash01234','Федоров Артем Викторович',3,'fedorov_a@mail.ru','89190009900'),(8,'client_008','hash11234','Морозова Екатерина Олеговна',3,'moroz_e@ya.ru','89200001111'),(9,'client_009','hash22345','Волков Илья',3,'volkov_i@gmail.com','89210002222'),(10,'client_010','hash33456','Алексеева Анастасия Денисовна',3,'alekseeva@mail.ru','89220003333'),(11,'client_011','hash44567','Лебедев Никита Павлович',3,'lebedev_n@ya.ru','89230444433'),(12,'client_012','hash55678','Семенова Ольга Константиновна',3,'semenova_o@gmail.com','89240005555'),(13,'client_013','hash66789','Егоров Павел',3,'egorov_p@mail.ru','89250006666'),(14,'client_014','hash77890','Павлова Татьяна Евгеньевна',3,'pavlova_t@ya.ru','89260008888'),(15,'client_015','hash88901','Козлов Роман Борисович',3,'kozlov_r@gmail.com','89280008888'),(16,'client_016','hash99012','Степанова Юлия Аркадьевна',3,'stepanova_y@mail.ru','89280009999'),(17,'client_017','hash00123','Николаев Глеб Степанович',3,'nikolaev_g@ya.ru','89290123422'),(18,'client_018','hash11122','Орлова Виктория',3,'orlova_v@gmail.com','89300002345'),(19,'client_019','hash22233','Макаров Даниил Антонович',3,'makarov_d@mail.ru','89310003456'),(20,'client_020','hash33344','Андреева Полина Вячеславовна',3,'andreeva_p@ya.ru','89320004568'),(21,'client_021','hash44455','Захаров Кирилл Леонидович',3,'zaharov_k@gmail.com','89330005688'),(22,'client_022','hash55566','Зайцева Алина Федоровна',3,'zaitseva_a@mail.ru','893406889'),(23,'client_023','hash66677','Соловьев Владислав Игоревич',3,'soloviev_v@ya.ru','89350008890'),(24,'client_024','hash77788','Борисова Яна Станиславовна',3,'borisova_y@gmail.com','89360008901'),(25,'client_025','hash88899','Яковлев Арсений Максимович',3,'yakovlev_a@mail.ru','89380009012'),(26,'client_026','hash99900','Григорьева Вера Руслановна',3,'grigorieva_v@ya.ru','89001112233'),(27,'client_027','hash00011','Романов Вадим',3,'romanov_v@gmail.com','89002223344'),(28,'admin','admin','admin',1,'admin','89002223345'),(29,'manager','manager','manager',2,'manager','89002223346'),(30,'gost','gost','gost',4,'gost','89002223346');
/*!40000 ALTER TABLE `client` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `manufacturer`
--

DROP TABLE IF EXISTS `manufacturer`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `manufacturer` (
  `idmanufacturer` int NOT NULL AUTO_INCREMENT,
  `name` varchar(45) NOT NULL,
  PRIMARY KEY (`idmanufacturer`)
) ENGINE=InnoDB AUTO_INCREMENT=24 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `manufacturer`
--

LOCK TABLES `manufacturer` WRITE;
/*!40000 ALTER TABLE `manufacturer` DISABLE KEYS */;
INSERT INTO `manufacturer` VALUES (1,'Adidas'),(2,'Nike'),(3,'Kettler'),(4,'Fischer'),(5,'СпортМастер'),(6,'Spalding'),(7,'Mikasa'),(8,'Demix'),(9,'Torneo'),(10,'Joss'),(11,'Venum'),(12,'Wilson'),(13,'Speedo'),(14,'Puma'),(15,'Barbell'),(16,'Reebok'),(17,'Under Armour'),(18,'Outventure'),(19,'Nordway'),(20,'Deuter'),(21,'Stanley'),(22,'Everlast'),(23,'Head');
/*!40000 ALTER TABLE `manufacturer` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `order_prod`
--

DROP TABLE IF EXISTS `order_prod`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `order_prod` (
  `idorder` int NOT NULL AUTO_INCREMENT,
  `art` varchar(45) NOT NULL,
  `client_id` int NOT NULL,
  `status_id` int NOT NULL,
  `pick_up_point` varchar(45) NOT NULL,
  `date_order` date NOT NULL,
  `date_delivery` date DEFAULT NULL,
  `structure_order_id` int NOT NULL,
  `quantity` varchar(45) NOT NULL,
  PRIMARY KEY (`idorder`),
  KEY `order_client_idx` (`client_id`),
  KEY `order_status_idx` (`status_id`),
  KEY `order_product_idx` (`structure_order_id`),
  CONSTRAINT `order_client` FOREIGN KEY (`client_id`) REFERENCES `client` (`idclient`),
  CONSTRAINT `order_product` FOREIGN KEY (`structure_order_id`) REFERENCES `product` (`idproduct`),
  CONSTRAINT `order_status` FOREIGN KEY (`status_id`) REFERENCES `status` (`idstatus`)
) ENGINE=InnoDB AUTO_INCREMENT=39 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `order_prod`
--

LOCK TABLES `order_prod` WRITE;
/*!40000 ALTER TABLE `order_prod` DISABLE KEYS */;
INSERT INTO `order_prod` VALUES (1,'ORD-1001',1,1,'ул. Ленина, 15','2023-09-01','2023-09-05',1,'2'),(2,'ORD-1001',1,1,'ул. Ленина, 15','2023-09-01','2023-09-05',11,'1'),(3,'ORD-1002',2,2,'Пр. Мира, 42','2023-09-02',NULL,8,'1'),(4,'ORD-1003',3,1,'ул. Пушкина, 10','2023-09-05','2023-09-08',14,'1'),(5,'ORD-1003',3,1,'ул. Пушкина, 10','2023-09-05','2023-09-08',18,'2'),(6,'ORD-1004',1,3,'ул. Ленина, 15','2023-10-25','2023-10-30',4,'1'),(7,'ORD-1005',4,4,'ул. Гагарина, 8','2023-10-24','2023-10-29',20,'1'),(8,'ORD-1005',4,4,'ул. Гагарина, 8','2023-10-24','2023-10-29',21,'2'),(9,'ORD-1005',4,4,'ул. Гагарина, 8','2023-10-24','2023-10-29',23,'1'),(10,'ORD-1006',5,1,'пр. Строителей, 1','2023-09-10','2023-09-15',2,'1'),(11,'ORD-1007',6,1,'ул. Чехова, 33','2023-09-11','2023-09-14',6,'1'),(12,'ORD-1007',6,1,'ул. Чехова, 33','2023-09-11','2023-09-14',7,'4'),(13,'ORD-1008',25,3,'ул. Кирова, 12','2023-10-26','2023-11-01',24,'1'),(14,'ORD-1008',25,3,'ул. Кирова, 12','2023-10-26','2023-11-01',25,'3'),(15,'ORD-1009',8,4,'пер. Тихий, 4','2023-10-23','2023-10-28',27,'1'),(16,'ORD-1009',8,4,'пер. Тихий, 4','2023-10-23','2023-10-28',28,'3'),(17,'ORD-1010',9,2,'бульвар Роз, 7','2023-09-15',NULL,10,'1'),(18,'ORD-1011',10,1,'ул. Садовая, 19','2023-09-18','2023-09-22',15,'1'),(19,'ORD-1012',19,1,'пр. Победы, 50','2023-09-20','2023-09-25',19,'1'),(20,'ORD-1013',6,3,'ул. Новая, 2','2023-10-26','2023-10-31',13,'5'),(21,'ORD-1014',25,4,'ул. Северная, 9','2023-10-25','2023-10-29',12,'2'),(22,'ORD-1015',14,1,'ул. Южная, 11','2023-09-22','2023-09-26',3,'1'),(23,'ORD-1016',19,2,'ул. Ленина, 15','2023-10-01',NULL,22,'1'),(24,'ORD-1017',15,1,'пр. Ленина, 100','2023-09-25','2023-09-28',17,'2'),(25,'ORD-1018',6,3,'ул. Советская, 3','2023-10-26','2023-11-02',29,'1'),(26,'ORD-1018',6,3,'ул. Советская, 3','2023-10-26','2023-11-02',30,'2'),(27,'ORD-1019',17,4,'ул. Труда, 14','2023-10-22','2023-10-27',1,'10'),(28,'ORD-1020',18,1,'ул. Зеленая, 8','2023-10-05','2023-10-09',16,'1'),(29,'ORD-1021',25,1,'пер. Школьный, 1','2023-10-08','2023-10-12',26,'1'),(30,'ORD-1022',20,2,'ул. Цветочная, 5','2023-10-10',NULL,9,'1'),(31,'ORD-1023',6,3,'пр. Мира, 42','2023-10-26','2023-11-01',5,'2'),(32,'ORD-1024',22,4,'ул. Гагарина, 8','2023-10-24','2023-10-29',6,'1'),(33,'ORD-1025',23,1,'ул. Чехова, 33','2023-10-12','2023-10-16',11,'3'),(34,'ORD-1026',19,1,'бульвар Роз, 7','2023-10-15','2023-10-18',12,'1'),(35,'ORD-1027',25,3,'пр. Строителей, 1','2023-10-26','2023-11-03',24,'2'),(36,'ORD-1028',6,4,'ул. Кирова, 12','2023-10-25','2023-10-30',29,'2'),(37,'ORD-1029',26,1,'ул. Садовая, 19','2023-10-18','2023-10-22',20,'1'),(38,'ORD-1030',25,2,'Пр. Мира, 42','2023-10-20',NULL,8,'1');
/*!40000 ALTER TABLE `order_prod` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `product`
--

DROP TABLE IF EXISTS `product`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `product` (
  `idproduct` int NOT NULL,
  `art` varchar(45) NOT NULL,
  `name` varchar(45) NOT NULL,
  `category_id` int NOT NULL,
  `decript` varchar(225) NOT NULL,
  `manuf_id` int NOT NULL,
  `provider_id` int DEFAULT NULL,
  `price` varchar(45) NOT NULL,
  `sela` varchar(45) DEFAULT NULL,
  `ostatok` int NOT NULL,
  `unit_id` int NOT NULL,
  `photo` varchar(45) DEFAULT NULL,
  PRIMARY KEY (`idproduct`),
  KEY `product_cat_idx` (`category_id`),
  KEY `product_man_idx` (`manuf_id`),
  KEY `product_prov_idx` (`provider_id`),
  KEY `product_unit_idx` (`unit_id`),
  CONSTRAINT `product_cat` FOREIGN KEY (`category_id`) REFERENCES `category` (`idcategory`),
  CONSTRAINT `product_man` FOREIGN KEY (`manuf_id`) REFERENCES `manufacturer` (`idmanufacturer`),
  CONSTRAINT `product_prov` FOREIGN KEY (`provider_id`) REFERENCES `provider` (`idprovider`),
  CONSTRAINT `product_unit` FOREIGN KEY (`unit_id`) REFERENCES `unit` (`idunit`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `product`
--

LOCK TABLES `product` WRITE;
/*!40000 ALTER TABLE `product` DISABLE KEYS */;
INSERT INTO `product` VALUES (1,'P-001','Мяч футбольный Pro',1,'Профессиональный мяч',1,1,'4500.00','10%',15,4,NULL),(2,'P-002','Кроссовки беговые X1',2,'Для бега по асфальту',2,2,'8990.50',NULL,42,2,'cross x1.jpg'),(3,'P-003','Велотренажер Fit-3',3,'Домашний велотренажер',3,1,'25000.00','25%',5,1,'bike fit.png'),(4,'P-004','Лыжи беговые Skate',4,'Коньковый ход',4,2,'12500.00','5%',0,2,'ski skate.jpg'),(5,'P-005','Гантели разборные 15кг',3,'Стальные гантели',5,3,'3200.75','30%',20,2,NULL),(6,'P-006','Спортивный костюм',5,'Хлопок 100%',1,1,'6500.00','15%',8,1,'suit.jpg'),(7,'P-007','Мяч баскетбольный',1,'Для игры в зале',2,1,'3100.00',NULL,12,1,'basket.png'),(8,'P-008','Беговая дорожка RunMax',3,'Складная конструкция',3,2,'45900.00','5%',0,1,NULL),(9,'P-009','Бутсы футбольные',2,'Шиповки',2,1,'7500.00','25%',30,2,'boots.jpg'),(10,'P-010','Палки лыжные',4,'Карбоновые',4,2,'4100.50','10%',18,2,'poles.jpg'),(11,'P-011','Эспандер трубчатый',3,'Набор 5 шт',5,3,'950.00','50%',100,3,NULL),(12,'P-012','Футболка спортивная',5,'Дышащая ткань',1,1,'1800.00',NULL,50,1,'tshirt.jpg'),(13,'P-013','Мяч волейбольный',1,'Тренировочный',5,3,'2200.00','15%',25,1,'volley.png'),(14,'P-014','Перчатки для фитнеса',5,'Кожа/текстиль',2,2,'1250.00','25%',0,2,'gloves.jpg'),(15,'P-015','Мяч футбольный',1,'Профессиональный мяч для игр на газоне',1,1,'4500.50','10%',50,1,'adidas_ball.jpg'),(16,'P-016','Мяч баскетбольный',1,'Мяч для зала и улицы, размер 7',6,6,'3200.00',NULL,30,1,'bball_spalding.png'),(17,'P-017','Мяч волейбольный',1,'Мяч для классического волейбола',7,1,'3800.75','5%',120,1,'mikasa_vol.jpg'),(18,'P-018','Гантели разборные 15кг',6,'Набор гантелей в кейсе',8,5,'2500.00','25%',15,4,'dumbbell_15.png'),(19,'P-019','Гантели литые 5кг',6,'Неопреновое покрытие',9,5,'900.00',NULL,0,2,'dumbbell_5.jpg'),(20,'P-020','Штанга олимпийская',6,'Гриф 20кг + замки',3,6,'15000.00','15%',8,1,'barbell.png'),(21,'P-021','Блины для штанги 10кг',6,'Обрезиненные диски',15,6,'2100.50',NULL,40,1,'disk_10.jpg'),(22,'P-022','Беговая дорожка',7,'Складная, до 15 км/ч',3,4,'45000.00','30%',5,1,'treadmill.jpg'),(23,'P-023','Эллиптический тренажер',7,'Магнитная система нагрузки',9,4,'32000.00','10%',0,1,'elliptic.png'),(24,'P-024','Велотренажер',7,'Вертикальная посадка',3,4,'28000.00','5%',12,1,'bike.jpg'),(25,'P-025','Коврик для йоги',13,'Толщина 6мм, TPE',2,1,'1200.00','15%',200,1,'yoga_mat.jpg'),(26,'P-026','Фитнес-резинки',13,'Набор из 5 эспандеров',8,NULL,'600.00','25%',150,4,'bands.png'),(27,'P-027','Скакалка скоростная',13,'Металлический трос',16,6,'850.50',NULL,80,1,'rope.jpg'),(28,'P-028','Кроссовки беговые',2,'Амортизирующая подошва',2,7,'8900.00','20%',45,2,'nike_run.jpg'),(29,'P-029','Бутсы футбольные',2,'Шиповки для натурального газона',14,7,'7500.00','35%',25,2,'puma_boots.png'),(30,'P-030','Штангетки',2,'Обувь для тяжелой атлетики',1,7,'12000.00',NULL,10,2,'adipower.jpg'),(31,'P-031','Футболка компрессионная',9,'Отводит влагу',17,8,'2500.00','10%',60,1,'ua_shirt.png'),(32,'P-032','Шорты спортивные',9,'Легкие дышащие шорты',2,8,'1800.00',NULL,85,1,'nike_shorts.jpg'),(33,'P-033','Костюм спортивный',9,'Хлопок + полиэстер',14,8,'5500.00','15%',30,1,'puma_suit.jpg'),(34,'P-034','Палатка 3-местная',8,'Водостойкость 3000мм',18,9,'8500.00','25%',20,1,'tent_3.png'),(35,'P-035','Спальный мешок',8,'До -5 градусов комфорт',19,9,'3200.50','5%',40,1,'sleeping_bag.jpg'),(36,'P-036','Рюкзак туристический',8,'Объем 60 литров',20,6,'11000.00',NULL,15,1,'backpack.png'),(37,'P-037','Термос 1 литр',8,'Держит тепло 24 часа',21,9,'2800.00','10%',50,1,'thermos.jpg'),(38,'P-038','Боксерские перчатки',10,'Натуральная кожа, 12 унций',22,10,'4500.00',NULL,35,2,'gloves.png'),(39,'P-039','Капа одночелюстная',10,'Термопластичная',11,10,'500.00',NULL,100,1,'mouthguard.jpg'),(40,'P-040','Шлем боксерский',10,'С защитой скул',22,10,'3500.00','15%',18,1,'helmet.jpg'),(41,'P-041','Ракетка для тенниса',11,'Легкий графит',12,6,'9500.00','20%',12,1,'racket.png'),(42,'P-042','Мячи теннисные (3шт)',11,'Для грунтовых кортов',23,6,'900.00',NULL,60,5,'tennis_balls.jpg'),(43,'P-043','Очки для плавания',12,'Антифог, защита от УФ',13,11,'1800.00','5%',80,1,'goggles.png');
/*!40000 ALTER TABLE `product` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `provider`
--

DROP TABLE IF EXISTS `provider`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `provider` (
  `idprovider` int NOT NULL AUTO_INCREMENT,
  `name` varchar(45) NOT NULL,
  PRIMARY KEY (`idprovider`)
) ENGINE=InnoDB AUTO_INCREMENT=12 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `provider`
--

LOCK TABLES `provider` WRITE;
/*!40000 ALTER TABLE `provider` DISABLE KEYS */;
INSERT INTO `provider` VALUES (1,'ООО СпортОпт'),(2,'ЗАО АктивЛайф'),(3,'ИП Смирнов'),(4,'ООО ФитнесПро'),(5,'ИП Иванов'),(6,'ЗАО Актив'),(7,'ООО ОбувьПро'),(8,'ООО Текстиль'),(9,'ООО ТурСнаб'),(10,'ООО Ринг'),(11,'ООО ВодаСпорт');
/*!40000 ALTER TABLE `provider` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `role`
--

DROP TABLE IF EXISTS `role`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `role` (
  `idrole` int NOT NULL AUTO_INCREMENT,
  `name` varchar(45) NOT NULL,
  PRIMARY KEY (`idrole`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `role`
--

LOCK TABLES `role` WRITE;
/*!40000 ALTER TABLE `role` DISABLE KEYS */;
INSERT INTO `role` VALUES (1,'Админ'),(2,'Менеджер'),(3,'Клиент'),(4,'Гость');
/*!40000 ALTER TABLE `role` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `status`
--

DROP TABLE IF EXISTS `status`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `status` (
  `idstatus` int NOT NULL AUTO_INCREMENT,
  `name` varchar(45) NOT NULL,
  PRIMARY KEY (`idstatus`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `status`
--

LOCK TABLES `status` WRITE;
/*!40000 ALTER TABLE `status` DISABLE KEYS */;
INSERT INTO `status` VALUES (1,'Доставлен'),(2,'Отменен'),(3,'Формируется'),(4,'Отправлен');
/*!40000 ALTER TABLE `status` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `unit`
--

DROP TABLE IF EXISTS `unit`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `unit` (
  `idunit` int NOT NULL AUTO_INCREMENT,
  `name` varchar(45) NOT NULL,
  PRIMARY KEY (`idunit`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `unit`
--

LOCK TABLES `unit` WRITE;
/*!40000 ALTER TABLE `unit` DISABLE KEYS */;
INSERT INTO `unit` VALUES (1,'шт'),(2,'пара'),(3,'компл'),(4,'набор'),(5,'туба');
/*!40000 ALTER TABLE `unit` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-04-16 16:20:03
