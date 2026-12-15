#!/usr/bin/env node
/**
 * สร้าง database/schema.sql จาก database/seed.json
 * รัน: node database/build-schema.mjs
 */
import { readFileSync, writeFileSync } from 'node:fs'
import { fileURLToPath } from 'node:url'
import { dirname, join } from 'node:path'

const here = dirname(fileURLToPath(import.meta.url))
const seed = JSON.parse(readFileSync(join(here, 'seed.json'), 'utf8'))

const esc = (v) => {
  if (v === null || v === undefined) return 'NULL'
  if (typeof v === 'number') return Number.isFinite(v) ? String(v) : 'NULL'
  return "'" + String(v).replace(/\\/g, '\\\\').replace(/'/g, "''") + "'"
}

const values = (row) => Object.values(row).map(esc).join(', ')

function insertStmt(table, rows) {
  if (!rows.length) return `-- (no seed rows for ${table})`
  const cols = Object.keys(rows[0]).join(', ')
  const lines = rows.map((r) => `  (${values(r)})`)
  // DELETE ก่อน INSERT เพื่อให้ import ซ้ำได้โดยไม่ข้อมูลซ้ำ (รีเซ็ตตาราง content)
  return `DELETE FROM \`${table}\`;\nINSERT INTO \`${table}\` (${cols}) VALUES\n${lines.join(',\n')};`
}

const sql = `-- ============================================================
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
CREATE TABLE IF NOT EXISTS \`settings\` (
  \`skey\` VARCHAR(64)  NOT NULL,
  \`svalue\` TEXT NULL,
  \`updated_at\` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (\`skey\`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ---------------------------------------------------------------
-- vehicles : รุ่นรถ (pickup / suv / truck / tractor)
-- ---------------------------------------------------------------
CREATE TABLE IF NOT EXISTS \`vehicles\` (
  \`id\` INT UNSIGNED NOT NULL AUTO_INCREMENT,
  \`category\` VARCHAR(20) NOT NULL,
  \`name\` VARCHAR(160) NOT NULL,
  \`slug\` VARCHAR(180) NOT NULL,
  \`tagline\` VARCHAR(255) NULL,
  \`description\` TEXT NULL,
  \`image_url\` VARCHAR(500) NULL,
  \`price_from\` VARCHAR(60) NULL,
  \`is_featured\` TINYINT(1) NOT NULL DEFAULT 0,
  \`sort_order\` INT NOT NULL DEFAULT 0,
  \`status\` TINYINT(1) NOT NULL DEFAULT 1,
  \`created_at\` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  \`updated_at\` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (\`id\`),
  UNIQUE KEY \`uq_vehicles_slug\` (\`slug\`),
  KEY \`idx_vehicles_cat\` (\`category\`, \`status\`, \`sort_order\`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ---------------------------------------------------------------
-- promotions : โปรโมชั่น / ข้อเสนอ
-- ---------------------------------------------------------------
CREATE TABLE IF NOT EXISTS \`promotions\` (
  \`id\` INT UNSIGNED NOT NULL AUTO_INCREMENT,
  \`title\` VARCHAR(255) NOT NULL,
  \`badge\` VARCHAR(120) NULL,
  \`description\` TEXT NULL,
  \`image_url\` VARCHAR(500) NULL,
  \`valid_from\` DATE NULL,
  \`valid_to\` DATE NULL,
  \`is_active\` TINYINT(1) NOT NULL DEFAULT 1,
  \`sort_order\` INT NOT NULL DEFAULT 0,
  \`created_at\` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  \`updated_at\` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (\`id\`),
  KEY \`idx_promo_active\` (\`is_active\`, \`sort_order\`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ---------------------------------------------------------------
-- news : ข่าวสารและกิจกรรม
-- ---------------------------------------------------------------
CREATE TABLE IF NOT EXISTS \`news\` (
  \`id\` INT UNSIGNED NOT NULL AUTO_INCREMENT,
  \`title\` VARCHAR(255) NOT NULL,
  \`slug\` VARCHAR(255) NOT NULL,
  \`excerpt\` VARCHAR(500) NULL,
  \`content\` MEDIUMTEXT NULL,
  \`image_url\` VARCHAR(500) NULL,
  \`published_at\` DATETIME NULL,
  \`is_published\` TINYINT(1) NOT NULL DEFAULT 1,
  \`created_at\` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  \`updated_at\` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (\`id\`),
  UNIQUE KEY \`uq_news_slug\` (\`slug\`),
  KEY \`idx_news_pub\` (\`is_published\`, \`published_at\`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ---------------------------------------------------------------
-- branches : สาขา / โชว์รูม
-- ---------------------------------------------------------------
CREATE TABLE IF NOT EXISTS \`branches\` (
  \`id\` INT UNSIGNED NOT NULL AUTO_INCREMENT,
  \`name\` VARCHAR(200) NOT NULL,
  \`company\` VARCHAR(200) NULL,
  \`address\` TEXT NULL,
  \`phone_showroom\` VARCHAR(60) NULL,
  \`phone_service\` VARCHAR(60) NULL,
  \`line_id\` VARCHAR(60) NULL,
  \`line_url\` VARCHAR(300) NULL,
  \`map_url\` VARCHAR(500) NULL,
  \`lat\` DECIMAL(10,7) NULL,
  \`lng\` DECIMAL(10,7) NULL,
  \`sales_hours\` VARCHAR(200) NULL,
  \`service_hours\` VARCHAR(200) NULL,
  \`repair_hours\` VARCHAR(200) NULL,
  \`logo_url\` VARCHAR(500) NULL,
  \`photo_url\` VARCHAR(500) NULL,
  \`sort_order\` INT NOT NULL DEFAULT 0,
  \`is_active\` TINYINT(1) NOT NULL DEFAULT 1,
  \`created_at\` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  \`updated_at\` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (\`id\`),
  KEY \`idx_branch_active\` (\`is_active\`, \`sort_order\`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ---------------------------------------------------------------
-- products : สินค้าช้อปออนไลน์ (อะไหล่/ของแต่ง)
-- ---------------------------------------------------------------
CREATE TABLE IF NOT EXISTS \`products\` (
  \`id\` INT UNSIGNED NOT NULL AUTO_INCREMENT,
  \`name\` VARCHAR(200) NOT NULL,
  \`slug\` VARCHAR(220) NOT NULL,
  \`description\` TEXT NULL,
  \`image_url\` VARCHAR(500) NULL,
  \`price\` VARCHAR(60) NULL,
  \`category\` VARCHAR(60) NULL,
  \`is_active\` TINYINT(1) NOT NULL DEFAULT 1,
  \`sort_order\` INT NOT NULL DEFAULT 0,
  \`created_at\` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  \`updated_at\` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (\`id\`),
  UNIQUE KEY \`uq_products_slug\` (\`slug\`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ---------------------------------------------------------------
-- leads : ข้อมูลลูกค้าที่ยื่นผ่านฟอร์ม (ติดต่อ/นัดหมาย/สินเชื่อ)
-- ---------------------------------------------------------------
CREATE TABLE IF NOT EXISTS \`leads\` (
  \`id\` INT UNSIGNED NOT NULL AUTO_INCREMENT,
  \`name\` VARCHAR(150) NOT NULL,
  \`phone\` VARCHAR(40) NOT NULL,
  \`email\` VARCHAR(150) NULL,
  \`subject\` VARCHAR(255) NULL,
  \`message\` TEXT NULL,
  \`source\` VARCHAR(40) NOT NULL DEFAULT 'contact',
  \`status\` VARCHAR(20) NOT NULL DEFAULT 'new',
  \`ip\` VARCHAR(45) NULL,
  \`created_at\` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  \`updated_at\` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (\`id\`),
  KEY \`idx_leads_status\` (\`status\`, \`created_at\`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

SET FOREIGN_KEY_CHECKS = 1;

-- ============================================================
--  ข้อมูลตัวอย่าง (Seed data) – แก้ไขได้ตามจริงหลัง import
--  * หมายเหตุ: การ import ซ้ำจะรีเซ็ตข้อมูลในตาราง content
--    (settings/vehicles/promotions/news/branches/products)
--    โดยตาราง leads ไม่ถูกแตะต้อง
-- ============================================================

${insertStmt('settings', seed.settings)}

${insertStmt('vehicles', seed.vehicles)}

${insertStmt('promotions', seed.promotions)}

${insertStmt('news', seed.news)}

${insertStmt('branches', seed.branches)}

${insertStmt('products', seed.products)}
`

const out = join(here, 'schema.sql')
writeFileSync(out, sql, 'utf8')
console.log('เขียนไฟล์:', out)
console.log('  settings  :', seed.settings.length, 'รายการ')
console.log('  vehicles  :', seed.vehicles.length, 'รายการ')
console.log('  promotions:', seed.promotions.length, 'รายการ')
console.log('  news      :', seed.news.length, 'รายการ')
console.log('  branches  :', seed.branches.length, 'รายการ')
console.log('  products  :', seed.products.length, 'รายการ')
