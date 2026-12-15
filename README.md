# isuzusales.net – เว็บไซต์อีซูซุ เซลส์ (Nuxt JS + MariaDB/MySQL)

เว็บไซต์ศูนย์จำหน่ายและบริการอีซูซุ กลุ่มชลบุรีอีซูซุ
**ปรับปรุงใหม่เป็น Nuxt (Vue) + ฐานข้อมูล MariaDB/MySQL รันบนโฮสติ้ง Plesk**

---

## ภาพรวมเทคโนโลยี

| ส่วน | เทคโนโลยี |
|---|---|
| Frontend / SSR | **Nuxt 4** (Vue 3, Vite, Nitro) |
| ฐานข้อมูล | **MariaDB 10.x** หรือ **MySQL 8.x** (utf8mb4) |
| ตัวเชื่อมฐานข้อมูล | `mysql2` (connection pool) |
| โฮสติ้ง | **Plesk** (Node.js application + Nginx proxy + Let's Encrypt SSL) |
| โหมดทำงาน | SSR (render ฝั่งเซิร์ฟเวอร์ → SEO ดี) |

## ฟีเจอร์

- 🚗 หน้ารถครบทุกเซกเมนต์: รถปิกอัพ D-Max / รถอเนกประสงค์ MU-X / รถบรรทุก / รถแทรกเตอร์ พร้อมหน้ารายละเอียดรุ่นรถ (`/vehicles/[slug]`)
- 🏷️ โปรโมชั่น / รีวิว ดึงจากตาราง `promotions`
- 📰 ข่าวสารและกิจกรรม พร้อมหน้าบทความ (`/news/[slug]`)
- 🔧 ฟอร์มนัดหมายเข้ารับบริการ (`/services`) → บันทึกลงตาราง `leads`
- 💰 เครื่องคำนวณค่างวดออนไลน์ (`/finance`)
- 🛒 ช้อปออนไลน์ (`/shop`) จากตาราง `products`
- 📍 สาขา/โชว์รูม ทั้ง 3 บริษัท ในกลุ่ม (`/branches`)
- ⚙️ ค่าตั้งเว็บ (ชื่อ เวลาทำการ เบอร์โทร โซเชียล) แก้ที่ตาราง `settings` ไม่ต้องแก้โค้ด
- 🛡️ กันสแปมฟอร์มด้วย honeypot + validate ฝั่งเซิร์ฟเวอร์

## โครงสร้างโปรเจกต์

```
├── app/                      # ส่วน frontend (Nuxt 4 srcDir)
│   ├── assets/css/main.css   # ธีม/ดีไซน์หลัก
│   ├── components/           # SiteHeader, SiteFooter, VehicleCard, LeadForm ...
│   ├── composables/          # useSettings, useApiList
│   ├── layouts/default.vue
│   └── pages/                # /, /pickup, /mu-x, /truck, /promotion, /news ...
├── server/                   # API ฝั่งเซิร์ฟเวอร์ (Nitro)
│   ├── api/                  # settings, vehicles, promotions, news, branches,
│   │                         # products, categories, leads (POST)
│   └── utils/db.ts           # connection pool + fallback ข้อมูลตัวอย่าง
├── database/
│   ├── seed.json             # ★ ข้อมูลต้นแบบ (แก้ที่นี่ที่เดียว)
│   ├── schema.sql            # CREATE TABLE + INSERT (import เข้า MariaDB)
│   ├── build-schema.mjs      # สร้าง schema.sql จาก seed.json
│   └── import.mjs            # import schema.sql ผ่านคำสั่ง line (npm run db:import)
├── public/                   # robots.txt, sitemap.xml, favicon
├── nuxt.config.ts
├── ecosystem.config.js       # สำหรับรันด้วย PM2 (ทางเลือก)
└── .env.example              # ตัวอย่างค่า environment
```

## ตารางในฐานข้อมูล

| ตาราง | ใช้เก็บ |
|---|---|
| `settings` | ค่าตั้งเว็บ (key/value): เบอร์โทร, เวลาทำการ, โซเชียล, ข้อความ hero |
| `vehicles` | รุ่นรถ (category: `pickup`/`suv`/`truck`/`tractor`) |
| `promotions` | โปรโมชั่น/ข้อเสนอ |
| `news` | ข่าวสารและกิจกรรม |
| `branches` | สาขา/โชว์รูม (ที่อยู่ เบอร์ LINE map link) |
| `products` | สินค้าช้อปออนไลน์ |
| `leads` | ข้อมูลลูกค้าจากฟอร์มทุกฟอร์ม (ติดต่อ/นัดหมาย/สินเชื่อ) |

---

# 🚀 วิธี Deploy บน Plesk (แนะนำ)

## ข้อกำหนด

- Plesk เวอร์ชันใดก็ได้ที่ลง **Node.js extension** ได้ (Obsidian ขึ้นไป)
- Node.js 20+ บนเซิร์ฟเวอร์ (Plesk > Tools & Settings > Updates > Node.js)
- ฐานข้อมูล MariaDB/MySQL ที่ Plesk จัดเตรียมให้

## ขั้นที่ 1 – อัปโหลดโค้ด

วิธีใดก็ได้:

- **Git (แนะนำ):** เพิ่ม repo นี้ใน Plesk > Websites & Domains > Git แล้ว Deploy
- **File Manager / FTP:** อัปโหลดทั้งโปรเจกต์ (ยกเว้น `node_modules`, `.nuxt`, `.output`)
- **CI/CD:** ให้ build `npm run build` แล้วอัปโฟลเดอร์ `.output` + `package.json` ขึ้น

```bash
# หรือ build บนเครื่อง开发 แล้วอัปโหลด
npm ci
npm run build      # ได้ .output/
```

## ขั้นที่ 2 – สร้างฐานข้อมูลใน Plesk

1. Plesk > **Databases** > **Add Database**
   - ตั้งชื่อ เช่น `isuzusales`
   - สร้าง user เช่น `isuzusales_app` + รหัสผ่าน (จดไว้)
2. เปิด **phpMyAdmin** ของฐานข้อมูลนั้น > แท็บ **Import** > เลือก `database/schema.sql` > Go
   - ไฟล์นี้สร้างตารางทั้งหมด + ข้อมูลตัวอย่างให้พร้อมใช้ทันที
   - *(ทางเลือก)* รันคำสั่งบนเซิร์ฟเวอร์: `cp .env.example .env` → แก้ค่า DB แล้วรัน `npm run db:import`

## ขั้นที่ 3 – ตั้งค่า Environment

สร้างไฟล์ `.env` ใน root ของโปรเจกต์ (ดู `.env.example`):

```env
DB_HOST=localhost
DB_PORT=3306
DB_USER=isuzusales_app
DB_PASSWORD=รหัสผ่านจากขั้นที่ 2
DB_NAME=isuzusales
DB_FALLBACK=false
NUXT_PUBLIC_SITE_URL=https://www.isuzusales.net
```

> `DB_FALLBACK=false` ตอนขึ้นจริง → ถ้า DB มีปัญหา เซิร์ฟเวอร์จะ error ชัดเจนใน log
> (ตอน dev ปล่อย `true` เพื่อให้เว็บรันด้วยข้อมูลตัวอย่างได้แม้ยังไม่มี DB)

## ขั้นที่ 4 – รันแอปด้วย Node.js ของ Plesk

1. Plesk > **Websites & Domains** > โดเมนของคุณ > **Node.js**
   - **Application root:** `httpdocs` หรือโฟลเดอร์ที่อัปโค้ด (เช่น `/isuzusales`)
   - **Application startup file:** `.output/server/index.mjs`
   - **Application mode:** `production`
   - กด **Run NPM Install** (ให้ Plesk รัน `npm install`) แล้ว **Run NPM Build** (`npm run build`)
2. เปิด **Run App** → Nginx ของ Plesk จะทำ reverse proxy ให้อัตโนมัติ
3. ตั้ง **SSL (Let's Encrypt)** ที่หน้าเดียวกัน

> **หมายเหตุ:** ถ้า Plesk ไม่รองรับ startup file แบบ `.mjs` ให้สร้างไฟล์ `server.mjs`
> ที่มีเนื้อหา `import('./.output/server/index.mjs')` แล้วตั้ง startup file เป็น `server.mjs`

### ทางเลือก – รันด้วย PM2 (เซิร์ฟเวอร์เดียวหลายโดเมน)

```bash
npm ci && npm run build
npm install -g pm2
pm2 start ecosystem.config.js
pm2 save && pm2 startup
```

แล้วตั้ง Nginx reverse proxy ใน Plesk (Websites & Domains > โดเมน > Apache & Nginx Settings)
ชี้ไปที่ `http://127.0.0.1:3000` สำหรับ path ทุก path

---

# 💻 พัฒนาในเครื่อง (Local dev)

```bash
npm install
npm run dev          # http://localhost:3000
```

- ยังไม่มี DB? ไม่ต้องตั้งอะไรเลย — ระบบจะใช้ **ข้อมูลตัวอย่าง** อัตโนมัติ (fallback)
- มี DB แล้ว: `cp .env.example .env` → แก้ค่า → `npm run db:import` → `npm run dev`

คำสั่งที่ใช้บ่อย:

| คำสั่ง | หน้าที่ |
|---|---|
| `npm run dev` | โหมดพัฒนา (hot reload) |
| `npm run build` | build สำหรับ production → `.output/` |
| `npm run start` | รัน production build |
| `npm run db:schema` | สร้าง `schema.sql` ใหม่จาก `seed.json` |
| `npm run db:import` | import `schema.sql` เข้า DB ตาม `.env` |

---

# ✏️ การแก้ไขข้อมูลเว็บ

| ต้องการแก้ | แก้ที่ไหน |
|---|---|
| เบอร์โทร / เวลาทำการ / โซเชียล / ข้อความบน hero | ตาราง `settings` (phpMyAdmin) |
| เพิ่ม/แก้รุ่นรถ | ตาราง `vehicles` |
| เพิ่มโปรโมชั่น | ตาราง `promotions` |
| เพิ่มข่าวสาร | ตาราง `news` |
| เพิ่มสาขา | ตาราง `branches` |
| ดูข้อมูลลูกค้าที่ยื่นฟอร์ม | ตาราง `leads` (เรียงล่าสุดก่อน) |
| เปลี่ยนรูปภาพ | คอลัมน์ `*_url` ในตารางต่าง ๆ (ใส่ URL รูป) |

> ข้อมูลตัวอย่างใน `database/seed.json` เป็นข้อมูลจากเว็บเดิม/ตัวอย่าง
> **ควรตรวจสอบและแก้ให้ตรงจริงก่อนขึ้น production** แล้วรัน `npm run db:schema` + import ใหม่
> (การ import ซ้ำจะรีเซ็ตตาราง content แต่ **`leads` ไม่ถูกแตะ**)

---

# 🔌 API ที่ให้บริการ

| Method | Endpoint | คำอธิบาย |
|---|---|---|
| GET | `/api/settings` | ค่าตั้งเว็บทั้งหมด |
| GET | `/api/categories` | หมวดหมู่รถ (ป้าย + ลิงก์) |
| GET | `/api/vehicles?category=pickup` | รถตามหมวด (`featured=1`, `slug=`, `limit=`) |
| GET | `/api/promotions?limit=6` | โปรโมชั่น |
| GET | `/api/news?limit=6` | ข่าวสาร (`slug=` สำหรับบทความเดียว) |
| GET | `/api/branches` | สาขาทั้งหมด |
| GET | `/api/products` | สินค้าช้อป |
| POST | `/api/leads` | บันทึกฟอร์มลูกค้า (name, phone, email?, subject?, message?, source) |

---

# 🖼 หมายเหตุเรื่องรูปภาพ

รูปภาพส่วนหนึ่งอ้างอิงจาก CDN ของเว็บเดิม (`static.wixstatic.com`)
เพื่อให้เว็บ preview ได้ทันที – **แนะนำให้ดาวน์โหลดมาเก็บใน `public/images/`
แล้วแก้ค่า `image_url` ใน DB เป็น `/images/xxx.jpg` ก่อนขึ้น production จริง**

# 🔒 ความปลอดภัย

- ฟอร์มทุกใบ validate ฝั่งเซิร์ฟเวอร์ + honeypot กันบอท
- รหัสผ่าน DB เก็บใน `.env` (อย่า commit)
- เปิด SSL (Let's Encrypt) บน Plesk เสมอ
