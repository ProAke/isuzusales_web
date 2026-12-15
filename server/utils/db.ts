import { createPool, type Pool, type RowDataPacket } from 'mysql2/promise'
import { readFileSync } from 'node:fs'
import { join } from 'node:path'
import seed from '../../database/seed.json'

/**
 * โหลดไฟล์ .env (ถ้ามี) เพื่อให้ `node .output/server/index.mjs` ตรงจาก root
 * ก็ยังอ่านค่า DB_* ได้โดยไม่ต้องพึ่ง shell environment — เหมาะกับ Plesk Node.js
 */
function loadDotEnv() {
  const candidates = [join(process.cwd(), '.env')]
  try {
    const here = new URL('.', import.meta.url).pathname // .output/server/
    candidates.push(join(here, '../../.env'))
  } catch {
    /* noop */
  }
  for (const p of candidates) {
    let content: string
    try {
      content = readFileSync(p, 'utf8')
    } catch {
      continue
    }
    for (const line of content.split(/\r?\n/)) {
      const m = line.match(/^\s*([A-Z0-9_]+)\s*=\s*(.*)\s*$/i)
      if (!m) continue
      if (process.env[m[1]] === undefined) {
        process.env[m[1]] = m[2].replace(/^["']|["']$/g, '')
      }
    }
    break
  }
}
loadDotEnv()

/** ข้อมูลตัวอย่างสำหรับ fallback เมื่อเชื่อมต่อฐานข้อมูลไม่ได้ */
export const seedData = seed as unknown as {
  settings: { skey: string; svalue: string }[]
  vehicles: any[]
  promotions: any[]
  news: any[]
  branches: any[]
  products: any[]
  vehicles_categories: any[]
}

function dbConfig() {
  return {
    host: process.env.DB_HOST || 'localhost',
    port: Number(process.env.DB_PORT || 3306),
    user: process.env.DB_USER || 'root',
    password: process.env.DB_PASSWORD || '',
    database: process.env.DB_NAME || 'isuzusales',
    waitForConnections: true,
    connectionLimit: 10,
    charset: 'utf8mb4',
    connectTimeout: 6000
  }
}

/** เปิดใช้ fallback เป็นข้อมูลตัวอย่างหรือไม่ */
export function fallbackEnabled() {
  return (process.env.DB_FALLBACK ?? 'true').toLowerCase() !== 'false'
}

let pool: Pool | null = null

export function getPool(): Pool {
  if (!pool) pool = createPool(dbConfig())
  return pool
}

/**
 * ยิง query ต่อ MariaDB/MySQL
 * ถ้าล้มเหลวและเปิด fallback ไว้ → คืนข้อมูลตัวอย่างแทน (เพื่อให้เว็บ preview ได้ตลอด)
 */
export async function queryOrFallback<T = RowDataPacket[]>(
  sql: string,
  params: unknown[],
  fallback: T | (() => T)
): Promise<{ rows: T; source: 'database' | 'fallback' }> {
  try {
    const [rows] = await getPool().query(sql, params)
    return { rows: rows as T, source: 'database' }
  } catch (err: any) {
    console.error(`[db] query failed (${err?.code || 'ERROR'}): ${err?.message}`)
    if (!fallbackEnabled()) throw err
    const data = typeof fallback === 'function' ? (fallback as () => T)() : fallback
    return { rows: data, source: 'fallback' }
  }
}

export type LeadInput = {
  name: string
  phone: string
  email?: string
  subject?: string
  message?: string
  source?: string
  website?: string // honeypot
}

/**
 * บันทึกข้อมูลลูกค้า (ฟอร์มติดต่อ/นัดหมายบริการ/สินเชื่อ)
 * ถ้า DB ล่ม + fallback เปิด → บันทึกลงไฟล์ leads-fallback.jsonl ชั่วคราว
 */
export async function insertLead(input: LeadInput): Promise<{ source: 'database' | 'fallback' }> {
  const sql = `
    INSERT INTO leads (name, phone, email, subject, message, source, ip, status)
    VALUES (?, ?, ?, ?, ?, ?, ?, 'new')
  `
  const values = [
    input.name.slice(0, 150),
    input.phone.slice(0, 40),
    input.email?.slice(0, 150) || null,
    input.subject?.slice(0, 255) || null,
    input.message?.slice(0, 5000) || null,
    (input.source || 'contact').slice(0, 40),
    null
  ]

  try {
    await getPool().query(sql, values)
    return { source: 'database' }
  } catch (err: any) {
    console.error(`[db] insert lead failed (${err?.code || 'ERROR'}): ${err?.message}`)
    if (!fallbackEnabled()) throw err
    const { appendFile, mkdir } = await import('node:fs/promises')
    const line = JSON.stringify({ ...input, website: undefined, created_at: new Date().toISOString() })
    await mkdir('.data', { recursive: true }).catch(() => {})
    await appendFile('.data/leads-fallback.jsonl', line + '\n', 'utf8').catch((e) => {
      console.error('[db] cannot write fallback lead file:', e)
    })
    return { source: 'fallback' }
  }
}
