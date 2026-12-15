<script setup lang="ts">
const { data: settings } = useSettings()

const quickLinks = [
  { label: 'รถปิกอัพอีซูซุ D-Max', to: '/pickup' },
  { label: 'รถอเนกประสงค์ MU-X', to: '/mu-x' },
  { label: 'รถบรรทุกอีซูซุ', to: '/truck' },
  { label: 'โปรโมชั่น / รีวิว', to: '/promotion' },
  { label: 'ข่าวสารและกิจกรรม', to: '/news' },
  { label: 'นัดหมายเข้ารับบริการ', to: '/services' }
]

function s(key: string, fallback = '') {
  return settings.value?.[key] || fallback
}
</script>

<template>
  <footer class="site-footer">
    <div class="footer-main">
      <div class="container footer-grid">
        <div class="footer-col footer-about">
          <div class="footer-logo">
            <span class="logo-mark">ISUZU</span>
            <span class="logo-sub">SALES</span>
          </div>
          <p>
            {{ s('site_tagline', 'ศูนย์จำหน่ายและบริการอีซูซุอย่างเป็นทางการ กลุ่มชลบุรีอีซูซุ – ชลบุรี กรุงเทพฯ และระยอง') }}
          </p>
          <div class="socials">
            <a :href="s('facebook_url', 'https://www.facebook.com/cisisuzu')" target="_blank" rel="noopener" aria-label="Facebook">
              <svg viewBox="0 0 24 24" width="18" height="18" fill="currentColor"><path d="M22 12a10 10 0 10-11.6 9.9v-7H7.9V12h2.5V9.8c0-2.5 1.5-3.9 3.8-3.9 1.1 0 2.2.2 2.2.2v2.5h-1.3c-1.2 0-1.6.8-1.6 1.6V12h2.8l-.4 2.9h-2.4v7A10 10 0 0022 12z"/></svg>
            </a>
            <a :href="s('line_url', 'https://line.me/R/ti/p/@qpn6186n')" target="_blank" rel="noopener" aria-label="LINE">
              <svg viewBox="0 0 24 24" width="18" height="18" fill="currentColor"><path d="M12 3C6.48 3 2 6.58 2 11c0 3.95 3.5 7.25 8.25 7.9.32.07.76.21.87.49.1.25.07.65.03.9l-.14.86c-.04.25-.2.98.86.53s5.73-3.37 7.82-5.78C21.36 14.5 22 12.85 22 11c0-4.42-4.48-8-10-8zM8.6 13.2H6.2c-.3 0-.55-.24-.55-.54V9.3c0-.3.25-.54.55-.54s.55.24.55.54v2.82h1.85c.3 0 .55.24.55.54s-.25.54-.55.54zm1.24-.54c0 .3-.25.54-.55.54s-.55-.24-.55-.54V9.3c0-.3.25-.54.55-.54s.55.24.55.54v3.36zm4.66.54h-2.3c-.3 0-.55-.24-.55-.54V9.3c0-.3.25-.54.55-.54h2.3c.3 0 .55.24.55.54s-.25.54-.55.54H13.7v.72h1.4c.3 0 .55.24.55.54s-.25.54-.55.54H13.7v.74h1.65c.3 0 .55.24.55.54s-.25.54-.55.54zm4.2-2.17c.3 0 .55.24.55.54s-.25.54-.55.54h-1.3v1.09h1.3c.3 0 .55.24.55.54s-.25.54-.55.54h-1.85c-.3 0-.55-.24-.55-.54V9.3c0-.3.25-.54.55-.54h1.85c.3 0 .55.24.55.54s-.25.54-.55.54H19.2v1.07h1.3z"/></svg>
            </a>
            <a :href="s('youtube_url', 'https://www.youtube.com/channel/UC2-DPfXrVnBj58e0titwG5A')" target="_blank" rel="noopener" aria-label="YouTube">
              <svg viewBox="0 0 24 24" width="18" height="18" fill="currentColor"><path d="M21.6 7.2a2.5 2.5 0 00-1.8-1.8C18.2 5 12 5 12 5s-6.2 0-7.8.4A2.5 2.5 0 002.4 7.2 26 26 0 002 12a26 26 0 00.4 4.8 2.5 2.5 0 001.8 1.8c1.6.4 7.8.4 7.8.4s6.2 0 7.8-.4a2.5 2.5 0 001.8-1.8A26 26 0 0022 12a26 26 0 00-.4-4.8zM10 15.2V8.8L15.5 12 10 15.2z"/></svg>
            </a>
            <a :href="s('messenger_url', 'https://m.me/cisisuzu')" target="_blank" rel="noopener" aria-label="Messenger">
              <svg viewBox="0 0 24 24" width="18" height="18" fill="currentColor"><path d="M12 2C6.3 2 2 6.2 2 11.8c0 3.1 1.4 5.8 3.7 7.6v3.7l3.4-1.9c.9.3 1.9.4 2.9.4 5.7 0 10-4.2 10-9.8S17.7 2 12 2zm1 13.1l-2.6-2.7-5 2.7 5.5-5.8 2.6 2.7 4.9-2.7-5.4 5.8z"/></svg>
            </a>
          </div>
        </div>

        <div class="footer-col">
          <h4>ลิงก์ด่วน</h4>
          <ul>
            <li v-for="l in quickLinks" :key="l.to"><NuxtLink :to="l.to">{{ l.label }}</NuxtLink></li>
          </ul>
        </div>

        <div class="footer-col">
          <h4>วันและเวลาทำการ</h4>
          <ul class="hours">
            <li><strong>แผนกขาย</strong><span>{{ s('sales_hours', 'จันทร์ – เสาร์ 08:30 – 17:00 น.') }}</span></li>
            <li><strong>ศูนย์บริการ</strong><span>{{ s('service_hours', 'อาทิตย์ 08:30 – 17:00 น.') }}</span></li>
            <li><strong>รับแจ้งซ่อม</strong><span>{{ s('repair_hours', '07:00 น. เป็นต้นไป') }}</span></li>
          </ul>
        </div>

        <div class="footer-col">
          <h4>ติดต่อเรา</h4>
          <ul class="contact">
            <li>
              <strong>โชว์รูมขาย</strong>
              <a :href="'tel:' + s('showroom_phone_raw', '038386917')">{{ s('showroom_phone', '038-386-691-710') }}</a>
            </li>
            <li>
              <strong>ศูนย์บริการ</strong>
              <a :href="'tel:' + s('service_phone_raw', '0892453861')">{{ s('service_phone', '089-245-3861') }}</a>
            </li>
            <li>
              <strong>LINE</strong>
              <a :href="s('line_url', 'https://line.me/R/ti/p/@qpn6186n')" target="_blank" rel="noopener">{{ s('line_id', '@cisisuzu') }}</a>
            </li>
            <li>
              <strong>ที่อยู่</strong>
              <span>{{ s('address', '46/2 หมู่ 7 เสม็ด-อ่างศิลา ซอย 10 อ.เมือง จ.ชลบุรี 20130') }}</span>
            </li>
          </ul>
        </div>
      </div>
    </div>

    <div class="footer-bottom">
      <div class="container footer-bottom-inner">
        <span>{{ s('copyright', 'สงวนลิขสิทธิ์ © 2026 บริษัท กลุ่มชลบุรีอีซูซุ จำกัด') }}</span>
        <NuxtLink to="/privacy-policy">นโยบายความเป็นส่วนตัว (Privacy Policy)</NuxtLink>
      </div>
    </div>
  </footer>
</template>

<style scoped>
.site-footer {
  background: #101216;
  color: #b9bec8;
  margin-top: auto;
}

.footer-main {
  padding: 56px 0 40px;
}

.footer-grid {
  display: grid;
  grid-template-columns: 1.4fr 1fr 1.1fr 1.2fr;
  gap: 36px;
}

.footer-logo {
  display: flex;
  align-items: baseline;
  gap: 8px;
  margin-bottom: 14px;
}

.footer-logo .logo-mark {
  font-family: 'Kanit', sans-serif;
  font-weight: 700;
  font-size: 30px;
  letter-spacing: 0.04em;
  color: var(--isuzu-red);
  transform: skewX(-8deg);
}

.footer-logo .logo-sub {
  font-family: 'Kanit', sans-serif;
  font-weight: 600;
  letter-spacing: 0.3em;
  font-size: 13px;
  color: #fff;
}

.footer-about p {
  font-size: 14.5px;
  color: #9aa0ab;
}

.socials {
  display: flex;
  gap: 10px;
  margin-top: 16px;
}

.socials a {
  width: 38px;
  height: 38px;
  border-radius: 50%;
  background: rgba(255, 255, 255, 0.08);
  color: #fff;
  display: flex;
  align-items: center;
  justify-content: center;
  transition: all 0.2s ease;
}

.socials a:hover {
  background: var(--isuzu-red);
  transform: translateY(-3px);
}

.footer-col h4 {
  color: #fff;
  font-size: 17px;
  margin-bottom: 16px;
  position: relative;
  padding-bottom: 10px;
}

.footer-col h4::after {
  content: '';
  position: absolute;
  left: 0;
  bottom: 0;
  width: 34px;
  height: 3px;
  background: var(--isuzu-red);
  border-radius: 2px;
}

.footer-col ul {
  list-style: none;
  margin: 0;
  padding: 0;
  display: flex;
  flex-direction: column;
  gap: 9px;
  font-size: 14.5px;
}

.footer-col ul a:hover {
  color: #fff;
}

.hours li,
.contact li {
  display: flex;
  flex-direction: column;
  gap: 1px;
}

.hours strong,
.contact strong {
  color: #e6e8ec;
  font-weight: 600;
  font-size: 13.5px;
}

.contact a {
  color: #fff;
  font-weight: 600;
}

.footer-bottom {
  border-top: 1px solid rgba(255, 255, 255, 0.09);
  padding: 16px 0;
  font-size: 13.5px;
}

.footer-bottom-inner {
  display: flex;
  justify-content: space-between;
  gap: 12px;
  flex-wrap: wrap;
}

.footer-bottom a {
  color: #d7dae0;
}

.footer-bottom a:hover {
  color: var(--isuzu-red);
}

@media (max-width: 1024px) {
  .footer-grid {
    grid-template-columns: 1fr 1fr;
  }
}

@media (max-width: 640px) {
  .footer-grid {
    grid-template-columns: 1fr;
    gap: 28px;
  }
}
</style>
