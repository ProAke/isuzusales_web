#!/usr/bin/env node
/**
 * Import ฐานข้อมูล (schema.sql) เข้า MariaDB/MySQL
 * รัน: npm run db:import
 *
 * อ่านค่าจาก environment หรือไฟล์ .env (ตามแบบ Nuxt):
 *   DB_HOST, DB_PORT, DB_USER, DB_PASSWORD, DB_NAME
 */
import { readFileSync, existsSync } from 'node:fs'
import { fileURLToPath } from 'node:url'
import { dirname, join } from 'node:path'
import { createConnection } from 'mysql2/promise'

const here = dirname(fileURLToPath(import.meta.url))

// ---- อ่าน .env แบบง่าย ----
function loadEnv() {
  const envPath = join(here, '..', '.env')
  if (!existsSync(envPath)) return
  for (const line of readFileSync(envPath, 'utf8').split(/\r?\n/)) {
    const m = line.match(/^\s*([A-Z0-9_]+)\s*=\s*(.*)\s*$/i)
    if (!m) continue
    if (process.env[m[1]] === undefined) {
      process.env[m[1]] = m[2].replace(/^["']|["']$/g, '')
    }
  }
}
loadEnv()

const config = {
  host: process.env.DB_HOST || 'localhost',
  port: Number(process.env.DB_PORT || 3306),
  user: process.env.DB_USER,
  password: process.env.DB_PASSWORD || '',
  database: process.env.DB_NAME,
  multipleStatements: true
}

if (!config.user || !config.database) {
  console.error('ยังไม่ได้ตั้ง DB_USER / DB_NAME — ตรวจสอบไฟล์ .env ก่อน (ดู .env.example)')
  process.exit(1)
}

const sqlPath = join(here, 'schema.sql')
if (!existsSync(sqlPath)) {
  console.error('ไม่พบ database/schema.sql — รันก่อน: node database/build-schema.mjs')
  process.exit(1)
}

const sql = readFileSync(sqlPath, 'utf8')

async function main() {
  console.log(`กำลัง import → mysql://${config.user}@${config.host}:${config.port}/${config.database}`)
  const conn = await createConnection(config)
  try {
    await conn.query(sql)
    const [tables] = await conn.query(
      `SELECT table_name AS t FROM information_schema.tables WHERE table_schema = ?`,
      [config.database]
    )
    console.log('Import สำเร็จ! ตารางในฐานข้อมูล:')
    for (const r of tables) console.log('  -', r.t)
  } finally {
    await conn.end()
  }
}

main().catch((err) => {
  console.error('Import ไม่สำเร็จ:', err.message)
  process.exit(1)
})
