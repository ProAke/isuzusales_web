const PHONE_RE = /^[0-9+\-() ]{8,20}$/
const EMAIL_RE = /^[^\s@]+@[^\s@]+\.[^\s@]{2,}$/

/**
 * รับข้อมูลฟอร์มจากลูกค้า (ติดต่อ / นัดหมายบริการ / ขอสินเชื่อ)
 * กัน spam ด้วย honeypot field "website"
 */
export default defineEventHandler(async (event) => {
  const body = await readBody<Record<string, any>>(event).catch(() => null)
  if (!body || typeof body !== 'object') {
    throw createError({ statusCode: 400, statusMessage: 'Bad Request', message: 'ข้อมูลไม่ถูกต้อง' })
  }

  // honeypot: ถ้าบอทกรอกช่องนี้ → แกล้งสำเร็จแต่ไม่บันทึก
  if (body.website) {
    return { ok: true, data: { ignored: true } }
  }

  const name = String(body.name || '').trim()
  const phone = String(body.phone || '').trim()
  const email = String(body.email || '').trim()
  const subject = String(body.subject || '').trim()
  const message = String(body.message || '').trim()
  const source = String(body.source || 'contact').trim()

  if (name.length < 2) {
    throw createError({ statusCode: 422, message: 'กรุณากรอกชื่อ-นามสกุล' })
  }
  if (!PHONE_RE.test(phone)) {
    throw createError({ statusCode: 422, message: 'กรุณากรอกเบอร์โทรศัพท์ให้ถูกต้อง' })
  }
  if (email && !EMAIL_RE.test(email)) {
    throw createError({ statusCode: 422, message: 'รูปแบบอีเมลไม่ถูกต้อง' })
  }
  if (message.length > 5000) {
    throw createError({ statusCode: 422, message: 'ข้อความยาวเกินกำหนด' })
  }

  const { source: savedVia } = await insertLead({ name, phone, email, subject, message, source })

  return {
    ok: true,
    data: {
      saved: true,
      via: savedVia,
      message:
        savedVia === 'database'
          ? 'ขอบคุณครับ/คะ ข้อมูลของท่านได้รับการบันทึกเรียบร้อยแล้ว เราจะติดต่อกลับโดยเร็วที่สุด'
          : 'ขอบคุณครับ/คะ ข้อมูลของท่านได้รับเรียบร้อยแล้ว (อยู่ระหว่างการเชื่อมต่อฐานข้อมูล)'
    }
  }
})
