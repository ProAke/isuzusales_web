-- ============================================================
--  schema.sql – ฐานข้อมูล MariaDB/MySQL สำหรับ isuzusales.net
--  สร้างอัตโนมัติจาก database/seed.json (node database/build-schema.mjs)
--
--  วิธีใช้ (Plesk > Databases > phpMyAdmin > Import):
--    1. สร้างฐานข้อมูล + ผู้ใช้ในฐานข้อมูลก่อน แล้วแก้ค่าในหัวไฟล์นี้
--    2. Import ไฟล์นี้ทั้งไฟล์
--    3. หรือรัน: npm run db:import
-- ============================================================

SET NAMES utf8mb4;
SET time_zone = '+07:00';
SET FOREIGN_KEY_CHECKS = 0;

-- ---------------------------------------------------------------
-- settings : ค่าตั้งต่างๆ ของเว็บ (key/value)
-- ---------------------------------------------------------------
CREATE TABLE IF NOT EXISTS `settings` (
  `skey` VARCHAR(64)  NOT NULL,
  `svalue` TEXT NULL,
  `updated_at` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`skey`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ---------------------------------------------------------------
-- vehicles : รุ่นรถ (pickup / suv / truck / tractor)
-- ---------------------------------------------------------------
CREATE TABLE IF NOT EXISTS `vehicles` (
  `id` INT UNSIGNED NOT NULL AUTO_INCREMENT,
  `category` VARCHAR(20) NOT NULL,
  `name` VARCHAR(160) NOT NULL,
  `slug` VARCHAR(180) NOT NULL,
  `tagline` VARCHAR(255) NULL,
  `description` TEXT NULL,
  `image_url` VARCHAR(500) NULL,
  `price_from` VARCHAR(60) NULL,
  `is_featured` TINYINT(1) NOT NULL DEFAULT 0,
  `sort_order` INT NOT NULL DEFAULT 0,
  `status` TINYINT(1) NOT NULL DEFAULT 1,
  `created_at` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_vehicles_slug` (`slug`),
  KEY `idx_vehicles_cat` (`category`, `status`, `sort_order`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ---------------------------------------------------------------
-- promotions : โปรโมชั่น / ข้อเสนอ
-- ---------------------------------------------------------------
CREATE TABLE IF NOT EXISTS `promotions` (
  `id` INT UNSIGNED NOT NULL AUTO_INCREMENT,
  `title` VARCHAR(255) NOT NULL,
  `badge` VARCHAR(120) NULL,
  `description` TEXT NULL,
  `image_url` VARCHAR(500) NULL,
  `valid_from` DATE NULL,
  `valid_to` DATE NULL,
  `is_active` TINYINT(1) NOT NULL DEFAULT 1,
  `sort_order` INT NOT NULL DEFAULT 0,
  `created_at` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `idx_promo_active` (`is_active`, `sort_order`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ---------------------------------------------------------------
-- news : ข่าวสารและกิจกรรม
-- ---------------------------------------------------------------
CREATE TABLE IF NOT EXISTS `news` (
  `id` INT UNSIGNED NOT NULL AUTO_INCREMENT,
  `title` VARCHAR(255) NOT NULL,
  `slug` VARCHAR(255) NOT NULL,
  `excerpt` VARCHAR(500) NULL,
  `content` MEDIUMTEXT NULL,
  `image_url` VARCHAR(500) NULL,
  `published_at` DATETIME NULL,
  `is_published` TINYINT(1) NOT NULL DEFAULT 1,
  `created_at` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_news_slug` (`slug`),
  KEY `idx_news_pub` (`is_published`, `published_at`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ---------------------------------------------------------------
-- branches : สาขา / โชว์รูม
-- ---------------------------------------------------------------
CREATE TABLE IF NOT EXISTS `branches` (
  `id` INT UNSIGNED NOT NULL AUTO_INCREMENT,
  `name` VARCHAR(200) NOT NULL,
  `company` VARCHAR(200) NULL,
  `address` TEXT NULL,
  `phone_showroom` VARCHAR(60) NULL,
  `phone_service` VARCHAR(60) NULL,
  `line_id` VARCHAR(60) NULL,
  `line_url` VARCHAR(300) NULL,
  `map_url` VARCHAR(500) NULL,
  `lat` DECIMAL(10,7) NULL,
  `lng` DECIMAL(10,7) NULL,
  `sales_hours` VARCHAR(200) NULL,
  `service_hours` VARCHAR(200) NULL,
  `repair_hours` VARCHAR(200) NULL,
  `logo_url` VARCHAR(500) NULL,
  `photo_url` VARCHAR(500) NULL,
  `sort_order` INT NOT NULL DEFAULT 0,
  `is_active` TINYINT(1) NOT NULL DEFAULT 1,
  `created_at` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `idx_branch_active` (`is_active`, `sort_order`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ---------------------------------------------------------------
-- products : สินค้าช้อปออนไลน์ (อะไหล่/ของแต่ง)
-- ---------------------------------------------------------------
CREATE TABLE IF NOT EXISTS `products` (
  `id` INT UNSIGNED NOT NULL AUTO_INCREMENT,
  `name` VARCHAR(200) NOT NULL,
  `slug` VARCHAR(220) NOT NULL,
  `description` TEXT NULL,
  `image_url` VARCHAR(500) NULL,
  `price` VARCHAR(60) NULL,
  `category` VARCHAR(60) NULL,
  `is_active` TINYINT(1) NOT NULL DEFAULT 1,
  `sort_order` INT NOT NULL DEFAULT 0,
  `created_at` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_products_slug` (`slug`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ---------------------------------------------------------------
-- leads : ข้อมูลลูกค้าที่ยื่นผ่านฟอร์ม (ติดต่อ/นัดหมาย/สินเชื่อ)
-- ---------------------------------------------------------------
CREATE TABLE IF NOT EXISTS `leads` (
  `id` INT UNSIGNED NOT NULL AUTO_INCREMENT,
  `name` VARCHAR(150) NOT NULL,
  `phone` VARCHAR(40) NOT NULL,
  `email` VARCHAR(150) NULL,
  `subject` VARCHAR(255) NULL,
  `message` TEXT NULL,
  `source` VARCHAR(40) NOT NULL DEFAULT 'contact',
  `status` VARCHAR(20) NOT NULL DEFAULT 'new',
  `ip` VARCHAR(45) NULL,
  `created_at` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `idx_leads_status` (`status`, `created_at`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

SET FOREIGN_KEY_CHECKS = 1;

-- ============================================================
--  ข้อมูลตัวอย่าง (Seed data) – แก้ไขได้ตามจริงหลัง import
--  * หมายเหตุ: การ import ซ้ำจะรีเซ็ตข้อมูลในตาราง content
--    (settings/vehicles/promotions/news/branches/products)
--    โดยตาราง leads ไม่ถูกแตะต้อง
-- ============================================================

DELETE FROM `settings`;
INSERT INTO `settings` (skey, svalue) VALUES
  ('site_name', 'ISUZU SALES – กลุ่มชลบุรีอีซูซุ'),
  ('site_tagline', 'ศูนย์จำหน่ายและบริการอีซูซุอย่างเป็นทางการ – ชลบุรี กรุงเทพฯ และระยอง'),
  ('hero_image', 'https://static.wixstatic.com/media/071634_aa50931532ea4a67b34eecc8d9ba1c0d~mv2.jpg'),
  ('hero_title', 'อีซูซุทุกรุ่น พร้อมข้อเสนอที่คุ้มค่าที่สุด'),
  ('hero_subtitle', 'รถปิกอัพ D-Max • รถอเนกประสงค์ MU-X • รถบรรทุก – พร้อมศูนย์บริการมาตรฐานอีซูซุ'),
  ('showroom_phone', '038-386-691-710'),
  ('showroom_phone_raw', '038386917'),
  ('service_phone', '089-245-3861'),
  ('service_phone_raw', '0892453861'),
  ('sales_hours', 'จันทร์ – เสาร์ 08:30 – 17:00 น.'),
  ('service_hours', 'อาทิตย์ 08:30 – 17:00 น.'),
  ('repair_hours', '07:00 น. เป็นต้นไป'),
  ('line_id', '@cisisuzu'),
  ('line_url', 'https://line.me/R/ti/p/@qpn6186n'),
  ('facebook_url', 'https://www.facebook.com/cisisuzu'),
  ('youtube_url', 'https://www.youtube.com/channel/UC2-DPfXrVnBj58e0titwG5A'),
  ('messenger_url', 'https://m.me/cisisuzu'),
  ('address', '46/2 หมู่ 7 เสม็ด-อ่างศิลา ซอย 10 อ.เมือง จ.ชลบุรี 20130'),
  ('map_image', 'https://static.wixstatic.com/media/071634_c1fadbefbef4456ca7a070ddb8b69aaa~mv2.png'),
  ('copyright', 'สงวนลิขสิทธิ์ © 2022–2026 บริษัท กลุ่มชลบุรีอีซูซุ จำกัด'),
  ('about_text', 'กลุ่มชลบุรีอีซูซุ เป็นผู้จำหน่ายรถยนต์อีซูซุอย่างเป็นทางการ ครอบคลุมพื้นที่ชลบุรี กรุงเทพมหานคร และระยอง ประกอบด้วยบริษัท ชลบุรีอีซูซุเซลส์ จำกัด บริษัท อีซูซุกรุงเทพเซลส์ จำกัด และบริษัท ระยองอีซูซุเซลส์ จำกัด โดยให้บริการครบวงจร ทั้งจำหน่ายรถยนต์ใหม่ ศูนย์บริการซ่อมบำรุง อะไหล่แท้อีซูซุ และบริการสินเชื่อ เพื่อส่งมอบประสบการณ์ที่ดีที่สุดให้แก่ลูกค้าทุกท่าน');

DELETE FROM `vehicles`;
INSERT INTO `vehicles` (category, name, slug, tagline, description, image_url, price_from, is_featured, sort_order) VALUES
  ('pickup', 'All New Isuzu D-Max Hi-Lander 4 Doors', 'd-max-hilander-4doors', 'ปิกอัพสปอร์ต 4 ประตู นั่งสบาย ครบครัน', 'รถปิกอัพดีไซน์โฉบเฉี่ยว กับห้องโดยสารกว้างขวาง 4 ประตู เครื่องยนต์อีซูซุไดเร็กเทคโนโลยี ประหยัดน้ำมันและทรงพละกำลัง เหมาะทั้งการใช้งานและไลฟ์สไตล์ของทุกคนในครอบครัว', 'https://static.wixstatic.com/media/37b798_fd765b699afc43c19abef1a7fdb35256~mv2.jpg', NULL, 1, 1),
  ('pickup', 'All New Isuzu D-Max Hi-Lander 2 Doors', 'd-max-hilander-2doors', 'ปิกอัพแค็บกลาง คล่องตัว แกร่งทุกเส้นทาง', 'รถปิกอัพแค็บ 2 ประตู ตอบโจทย์การใช้งานหนัก พร้อมความแกร่งทนทานตามแบบฉบับอีซูซุ ดูแลรักษาง่าย คุ้มค่าทุกการลงทุน', 'https://static.wixstatic.com/media/37b798_fdc89be609ec480dab9cf8631712c951~mv2.jpg', NULL, 1, 2),
  ('pickup', 'Isuzu D-Max V-Cross', 'd-max-vcross', 'ปิกอัพขับเคลื่อน 4 ล้อ พลังเกินตัว', 'สายพันธุ์ออฟโรดกับระบบขับเคลื่อน 4 ล้อ แชสซีส์แกร่ง สมรรถนะเหนือชั้น พร้อมลุยทุกเส้นทางและทุกสภาพถนน', 'https://static.wixstatic.com/media/ff189e_26c5ce24900f49649ca916da5eb77f46~mv2.jpg', NULL, 1, 3),
  ('pickup', 'Isuzu D-Max Spark 2.2', 'd-max-spark-22', 'คุ้มค่า ผ่อนสบาย ตอบโจทย์งานหนัก', 'รถปิกอัพเพื่อการใช้งานที่คุ้มค่า กับเครื่องยนต์ 2.2 ลิตร ตอบโจทย์ทั้งงานบรรทุกและการเดินทางในชีวิตประจำวัน', 'https://static.wixstatic.com/media/ff189e_52f3c9e584c645ac9359c5ca9886d5a9~mv2.jpg', NULL, 0, 4),
  ('pickup', 'Isuzu D-Max Maxforce', 'd-max-maxforce', 'แรงเต็มกำลัง กับชุดแต่ง MAXFORCE', 'พิเศษสำหรับสายแต่งรถ กับชุดอุปกรณ์ MAXFORCE ที่เพิ่มทั้งความดุดันและสมรรถนะให้รถปิกอัพอีซูซุของคุณ', 'https://static.wixstatic.com/media/ff189e_3b372c85400f41659de48aa3367c4b6d~mv2.jpg', NULL, 0, 5),
  ('suv', 'All New Isuzu MU-X', 'all-new-mu-x', 'รถอเนกประสงค์ 7 ที่นั่ง หรู นุ่ม เงียบ', 'รถอเนกประสงค์ PPV ที่ให้ทั้งความหรูหรา ความสบายตลอดการเดินทาง และความปลอดภัยระดับสูง พร้อมพื้นที่กว้างขวางสำหรับทุกคนในครอบครัว', 'https://static.wixstatic.com/media/37b798_9d4a3a05adfc4f9cb6a280ade2e94d26~mv2.jpg', NULL, 1, 10),
  ('suv', 'Isuzu MU-X The Peak', 'mu-x-the-peak', 'รุ่นพิเศษ เต็มสมรรถนะเหนือระดับ', 'MU-X รุ่นพิเศษที่มาพร้อมอุปกรณ์อำนวยความสะดวกและดีไซน์ที่โฉบเฉี่ยว สำหรับผู้ที่ต้องการความแตกต่างอย่างมีระดับ', 'https://static.wixstatic.com/media/4db7e2_28ca77c1f3864a6fb55dcd2c5c4c394c~mv2.jpg', NULL, 0, 11),
  ('truck', 'Isuzu ELF Cab 4', 'elf-cab4', 'รถบรรทุกขนาดกลาง คล่องตัวในเมือง', 'รถบรรทุกอีซูซุเอลฟ์ แค็บ 4 ประตู เหมาะกับการขนส่งในเมือง ทนทาน ประหยัด และดูแลรักษาง่าย', 'https://static.wixstatic.com/media/ff189e_7709167b88b84e4290ce8091b0df9676~mv2.jpg', NULL, 0, 20),
  ('truck', 'Isuzu King of Truck', 'king-of-truck', 'ราชาแห่งรถบรรทุก งานหนักก็เอาอยู่', 'ตระกูลรถบรรทุกอีซูซุสำหรับงานหนัก สมรรถนะสูง ทนทานเป็นเลิศ พร้อมศูนย์บริการและอะไหล่แท้ทั่วประเทศ', 'https://static.wixstatic.com/media/4db7e2_503ec5ff4f0346bca202110801ee66e5~mv2.jpg', NULL, 1, 21),
  ('truck', 'Isuzu F-Series', 'f-series', 'รถบรรทุกเพื่อธุรกิจ พลังเหนือระดับ', 'รถบรรทุกฟีร์เซรี่ส์ ตอบโจทย์ธุรกิจขนส่งด้วยพละกำลังและความแข็งแกร่ง รองรับน้ำหนักบรรทุกได้อย่างมั่นใจ', 'https://static.wixstatic.com/media/4db7e2_1f7e2155221147cdb875c17cf7771f78~mv2.jpg', NULL, 0, 22),
  ('tractor', 'Isuzu GIGA Tractor', 'giga-tractor', 'หัวลากอีซูซุ จีก้า สำหรับงานขนส่งหนัก', 'รถหัวลากอีซูซุจีก้า สำหรับงานขนส่งระยะไกลและงานหนัก ประหยัดเชื้อเพลิง ปลอดภัย พร้อมระบบช่วงล่างที่มั่นใจทุกเส้นทาง', NULL, NULL, 0, 30);

DELETE FROM `promotions`;
INSERT INTO `promotions` (title, badge, description, image_url, is_active, sort_order) VALUES
  ('ดอกเบี้ยพิเศษ 1.49% สำหรับ MU-X', 'ดอกเบี้ยพิเศษ 1.49%', 'ข้อเสนอพิเศษสำหรับรถอเนกประสงค์ Isuzu MU-X ผ่อนสบาย ดอกเบี้ยต่ำ ค่างวดเริ่มต้นถูกที่สุด', 'https://static.wixstatic.com/media/ff189e_acfe9649567745e5a2c988f7a3dd45f3~mv2.jpg', 1, 1),
  ('ดอกเบี้ย 0.99% สำหรับ D-Max V-Cross', 'ดอกเบี้ย 0.99%', 'เป็นเจ้าของปิกอัพ D-Max V-Cross ได้ง่ายขึ้น กับอัตราดอกเบี้ยพิเศษ 0.99% ผ่อนนานสูงสุด', 'https://static.wixstatic.com/media/ff189e_26c5ce24900f49649ca916da5eb77f46~mv2.jpg', 1, 2),
  ('ผ่อนเริ่มต้น 4,xxx บาท/เดือน', 'ผ่อนเริ่มต้น 4,xxx บาท', 'โปรแรงสำหรับ D-Max Spark 2.2 ดาวน์ต่ำ ผ่อนเบา เหมาะกับทั้งการใช้งานและธุรกิจ', 'https://static.wixstatic.com/media/ff189e_52f3c9e584c645ac9359c5ca9886d5a9~mv2.jpg', 1, 3),
  ('D-Max MAXFORCE โปรแรงส์แห่งปี', 'โปรแรงส์แห่งปี', 'รับข้อเสนอสุดพิเศษพร้อมชุดแต่ง MAXFORCE เมื่อซื้อรถปิกอัพอีซูซุภายในงาน', 'https://static.wixstatic.com/media/ff189e_3b372c85400f41659de48aa3367c4b6d~mv2.jpg', 1, 4),
  ('รถบรรทุก CAB4S ใหม่ พร้อมข้อเสนอ', 'รถบรรทุกใหม่', 'เปิดตัวรถบรรทุก CAB4S ใหม่ กับแพ็กเกจสินเชื่อและบริการหลังการขายแบบครบวงจร', 'https://static.wixstatic.com/media/ff189e_7709167b88b84e4290ce8091b0df9676~mv2.jpg', 1, 5);

DELETE FROM `news`;
INSERT INTO `news` (title, slug, excerpt, content, image_url, published_at, is_published) VALUES
  ('ภาพบรรยากาศกิจกรรมลูกค้าสัมพันธ์', 'customer-relationship-event', 'รวมภาพบรรยากาศกิจกรรมลูกค้าสัมพันธ์ของทางโชว์รูม พร้อมมอบข้อเสนอพิเศษให้ลูกค้าที่มาร่วมงาน', 'ทางกลุ่มชลบุรีอีซูซุได้จัดกิจกรรมลูกค้าสัมพันธ์ขึ้น เพื่อขอบคุณลูกค้าทุกท่านที่ให้การสนับสนุนมาโดยตลอด ภายในงานมีกิจกรรมร่วมสนุก ตรวจเช็คสภาพรถฟรี และข้อเสนอสุดพิเศษสำหรับผู้ที่สนใจเป็นเจ้าของรถอีซูซุรุ่นต่าง ๆ

ลูกค้าที่สนใจสามารถสอบถามรายละเอียดเพิ่มเติมได้ที่โชว์รูมทุกสาขา หรือติดต่อผ่าน LINE @cisisuzu', 'https://static.wixstatic.com/media/071634_9a7124eb27ab4693a5b8538fc96aaab6~mv2.jpg', '2026-11-20 10:00:00', 1),
  ('อีซูซุร่วมออกบูธงานมหกรรมยานยนต์', 'motor-show-booth', 'พบกับบูธอีซูซุภายในงานมหกรรมยานยนต์ พร้อมรถครบทุกรุ่นและข้อเสนอพิเศษเฉพาะในงานเท่านั้น', 'อีซูซุร่วมออกบูธภายในงานมหกรรมยานยนต์ พบกับรถยนต์ครบทุกรุ่น ทั้งรถปิกอัพ D-Max รถอเนกประสงค์ MU-X และรถบรรทุก พร้อมทีมที่ปรึกษาการขายที่พร้อมให้คำแนะนำ

พิเศษ! ข้อเสนอและของสมนาคุณสำหรับผู้ที่จองรถภายในงานเท่านั้น', 'https://static.wixstatic.com/media/071634_fc0962ea318043acb337e2e9f12c155e~mv2.jpg', '2026-10-15 09:00:00', 1),
  ('กิจกรรมขับขี่ปลอดภัยกับอีซูซุ', 'safe-driving-activity', 'กิจกรรมอบรมการขับขี่อย่างปลอดภัย พร้อมทดสอบสมรรถนะรถในเส้นทางจริง', 'กลุ่มชลบุรีอีซูซุจัดกิจกรรมอบรมการขับขี่อย่างปลอดภัยให้แก่ลูกค้าและผู้ที่สนใจ พร้อมกิจกรรมทดสอบสมรรถนะรถในเส้นทางจริง เพื่อให้ทุกท่านมั่นใจในทุกการเดินทาง

ผู้ที่สนใจร่วมกิจกรรมในครั้งต่อไป สามารถติดตามประกาศได้ทาง Facebook ของเรา', 'https://static.wixstatic.com/media/071634_a4cdedc27cf04e5786854c4771a5130f~mv2.jpg', '2026-09-05 09:00:00', 1),
  ('แนะนำรถปิกอัพ Cab 4 1.9 S ใหม่', 'cab4-19s-new', 'แนะนำรถปิกอัพ Isuzu Cab 4 1.9 S ใหม่ ตอบโจทย์งานบรรทุกและความสบายในคันเดียว', 'Isuzu Cab 4 1.9 S ใหม่ พร้อมให้สัมผัสแล้วที่โชว์รูมทุกสาขา ด้วยเครื่องยนต์ 1.9 ลิตร ประหยัดน้ำมัน ห้องโดยสารกว้างขวาง และระบบความปลอดภัยครบครัน

ท่านสามารถนัดหมายทดลองขับได้ฟรี ผ่านแบบฟอร์มบนเว็บไซต์หรือ LINE @cisisuzu', 'https://static.wixstatic.com/media/071634_da336d0db2ab4cb395fdc59773090c17~mv2.jpg', '2026-08-01 09:00:00', 1);

DELETE FROM `branches`;
INSERT INTO `branches` (name, company, address, phone_showroom, phone_service, line_id, line_url, map_url, lat, lng, sales_hours, service_hours, repair_hours, logo_url, photo_url, sort_order, is_active) VALUES
  ('ชลบุรีอีซูซุเซลส์ (สำนักงานใหญ่)', 'บริษัท ชลบุรีอีซูซุเซลส์ จำกัด', '46/2 หมู่ 7 เสม็ด-อ่างศิลา ซอย 10 ต.เสม็ด อ.เมือง จ.ชลบุรี 20130', '038-386-691-710', '089-245-3861', '@cisisuzu', 'https://line.me/R/ti/p/@qpn6186n', 'https://www.google.com/maps/dir/?api=1&destination=13.829518137495,100.56940833684', 13.8295181, 100.5694083, 'จันทร์ – เสาร์ 08:30 – 17:00 น.', 'อาทิตย์ 08:30 – 17:00 น.', 'รับแจ้งซ่อม 07:00 น.', 'https://static.wixstatic.com/media/071634_28a59cab4e2847799f690b1c30ac1693~mv2.png', 'https://static.wixstatic.com/media/071634_bc7dc133d5084bf591006eb49d8532f5~mv2.jpg', 1, 1),
  ('อีซูซุกรุงเทพเซลส์ (สำนักงานใหญ่)', 'บริษัท อีซูซุกรุงเทพเซลส์ จำกัด', '1845/1 ถนนพหลโยธิน แขวงลาดยาว เขตจตุจักร กรุงเทพฯ 10900', '02-939-7322-24', '092-249-4464', '@iksline', 'https://line.me/R/ti/p/@iksline', 'https://www.google.com/maps/search/?api=1&query=%E0%B8%AD%E0%B8%B5%E0%B8%8B%E0%B8%B9%E0%B8%8B%E0%B8%B9%E0%B8%81%E0%B8%A3%E0%B8%B8%E0%B8%87%E0%B9%80%E0%B8%97%E0%B8%9E%E0%B8%AA%E0%B8%B5%E0%B8%95%E0%B8%AA%E0%B8%B1%E0%B8%8D%E0%B8%8D%E0%B8%B1%E0%B8%95%E0%B8%B4+%E0%B8%9E%E0%B8%B1%E0%B8%AB%E0%B8%A5%E0%B8%A2%E0%B8%98%E0%B8%B4%E0%B8%99', NULL, NULL, 'จันทร์ – ศุกร์ 08:30 – 18:00 น.', 'อาทิตย์ ปิด', 'รับแจ้งซ่อม 07:00 น.', 'https://static.wixstatic.com/media/071634_b277bda02e754dfa9178c67808e2c531~mv2.png', 'https://static.wixstatic.com/media/071634_82e17f86a7d14e749b3db93586793c0b~mv2.jpg', 2, 1),
  ('อีซูซุกรุงเทพเซลส์ สาขาบางนา', 'บริษัท อีซูซุกรุงเทพเซลส์ จำกัด', 'ถนนบางนา-ตราด กรุงเทพฯ', '02-751-1606-10', NULL, '@iksline', 'https://line.me/R/ti/p/@iksline', 'https://www.google.com/maps/search/?api=1&query=%E0%B8%AD%E0%B8%B5%E0%B8%8B%E0%B8%B9%E0%B8%8B%E0%B8%B9+%E0%B8%9A%E0%B8%87%E0%B8%99%E0%B8%B2', NULL, NULL, 'จันทร์ – ศุกร์ 08:30 – 18:00 น.', NULL, NULL, 'https://static.wixstatic.com/media/071634_b277bda02e754dfa9178c67808e2c531~mv2.png', NULL, 3, 1),
  ('อีซูซุกรุงเทพเซลส์ สาขาศรีนครินทร์', 'บริษัท อีซูซุกรุงเทพเซลส์ จำกัด', 'ถนนศรีนครินทร์ กรุงเทพฯ', '02-385-6692-96', NULL, '@iksline', 'https://line.me/R/ti/p/@iksline', 'https://www.google.com/maps/search/?api=1&query=%E0%B8%AD%E0%B8%B5%E0%B8%8B%E0%B8%B9%E0%B8%8B%E0%B8%B9+%E0%B8%A8%E0%B8%A3%E0%B8%B5%E0%B8%99%E0%B8%84%E0%B8%A3%E0%B8%B4%E0%B8%99%E0%B8%97%E0%B8%A3%E0%B8%B1%E0%B8%99', NULL, NULL, 'จันทร์ – ศุกร์ 08:30 – 18:00 น.', NULL, NULL, 'https://static.wixstatic.com/media/071634_b277bda02e754dfa9178c67808e2c531~mv2.png', NULL, 4, 1),
  ('อีซูซุกรุงเทพเซลส์ สาขาบางเสาธง', 'บริษัท อีซูซุกรุงเทพเซลส์ จำกัด', 'บางเสาธง สมุทรปราการ', '02-103-3133-39', NULL, '@iksline', 'https://line.me/R/ti/p/@iksline', 'https://www.google.com/maps/search/?api=1&query=%E0%B8%AD%E0%B8%B5%E0%B8%8B%E0%B8%B9%E0%B8%8B%E0%B8%B9+%E0%B8%9A%E0%B8%87%E0%B8%AA%E0%B8%B2%E0%B8%98%E0%B8%87', NULL, NULL, 'จันทร์ – ศุกร์ 08:30 – 18:00 น.', NULL, NULL, 'https://static.wixstatic.com/media/071634_b277bda02e754dfa9178c67808e2c531~mv2.png', NULL, 5, 1),
  ('ระยองอีซูซุเซลส์ (สำนักงานใหญ่)', 'บริษัท ระยองอีซูซุเซลส์ จำกัด', '54/3 หมู่ 3 ต.ทับมา อ.เมือง จ.ระยอง 21000', '038-623-862', '088-227-0161', '@risisuzu', 'https://line.me/R/ti/p/@risisuzu', 'https://www.google.com/maps/search/?api=1&query=%E0%B8%A3%E0%B8%B0%E0%B8%A2%E0%B8%87%E0%B8%AD%E0%B8%B5%E0%B8%8B%E0%B8%B9%E0%B8%8B%E0%B8%B9%E0%B8%8B%E0%B8%B5%E0%B8%95%E0%B9%80%E0%B8%8B%E0%B8%A5%E0%B8%AA%E0%B9%8C', NULL, NULL, 'จันทร์ – เสาร์ 08:30 – 18:00 น.', 'อาทิตย์ 08:30 – 17:00 น.', 'รับแจ้งซ่อม 07:30 น.', 'https://static.wixstatic.com/media/071634_5010075fcbb549a5b9856fa94f5f69bd~mv2.png', 'https://static.wixstatic.com/media/071634_0f890fa5a1b5450d9989aee0262b4ead~mv2.jpg', 6, 1);

DELETE FROM `products`;
INSERT INTO `products` (name, slug, description, image_url, price, category, sort_order) VALUES
  ('ชุดเกจ DEFI สปอร์ต', 'defi-gauge-sport', 'ชุดเกจอินดิเคเตอร์ดีไซน์สปอร์ต สำหรับสายแต่งตัวจริง เพิ่มความเท่ให้ห้องโดยสาร', 'https://static.wixstatic.com/media/4db7e2_cab2793074064f2b946b2eeca47147b9~mv2.jpg', NULL, 'accessories', 1),
  ('ของแต่ง MARVEL Edition', 'marvel-edition', 'ชุดอุปกรณ์ตกแต่งลิขสิทธิ์ MARVEL เติมลุคพิเศษให้รถคันโปรด', 'https://static.wixstatic.com/media/4db7e2_ba36c17d3af64ca5a504fb556a76586f~mv2.jpg', NULL, 'accessories', 2),
  ('สติกเกอร์แต่ง 95V', 'sticker-95v', 'สติกเกอร์ตกแต่งลาย 95V สำหรับสายแต่งภายนอก', 'https://static.wixstatic.com/media/4db7e2_47f693d589824f3b9d8707ba97ac1092~mv2.jpg', NULL, 'accessories', 3),
  ('อุปกรณ์ตกแต่งแท้อีซูซุ', 'genuine-accessories', 'อุปกรณ์ตกแต่งและของแต่งแท้จากอีซูซุ ออกแบบมาเพื่อรถของคุณโดยเฉพาะ', 'https://static.wixstatic.com/media/4db7e2_7c0dfc0c80a14c87b84b5cd05c86c434~mv2.jpg', NULL, 'genuine', 4),
  ('ชุดแต่ง MINERVA', 'minerva-kit', 'ชุดแต่งรอบคันดีไซน์ MINERVA ให้รถของคุณโฉบเฉี่ยวเหนือใคร', 'https://static.wixstatic.com/media/4db7e2_add2021ea6f646a2abdbbccd5280a6e2~mv2.jpg', NULL, 'accessories', 5),
  ('ของที่ระลึกอีซูซุ', 'isuzu-merchandise', 'สินค้าของที่ระลึกจากอีซูซุ สำหรับแฟนพันธุ์แท้อีซูซุ', 'https://static.wixstatic.com/media/071634_37eaddb8f1d142a18d8cafb903c930de~mv2.jpg', NULL, 'merchandise', 6);
