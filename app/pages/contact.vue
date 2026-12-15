<script setup lang="ts">
const { data: branches } = useApiList('contact-branches', '/api/branches')
const { data: settings } = useSettings()

function s(key: string, fallback = '') {
  return settings.value?.[key] || fallback
}

useSeoMeta({
  title: 'ติดต่อเรา | อีซูซุ เซลส์',
  description: 'ติดต่อโชว์รูมและศูนย์บริการอีซูซุในกลุ่มชลบุรีอีซูซุ พร้อมฟอร์มขอข้อมูลออนไลน์'
})
</script>

<template>
  <div>
    <section
      class="page-hero"
      style="--hero-img: url('https://static.wixstatic.com/media/071634_90ff18ad164a4cdcb56f6aabb88b459c~mv2.jpg')"
    >
      <div class="container">
        <div class="breadcrumb">
          <NuxtLink to="/">หน้าแรก</NuxtLink><span>›</span><span>ติดต่อเรา</span>
        </div>
        <span class="section-kicker">CONTACT US</span>
        <h1>ติดต่อเรา</h1>
        <p>มีคำถามเรื่องรถ โปรโมชั่น หรือต้องการนัดหมายบริการ? ฝากข้อมูลไว้ เราติดต่อกลับโดยเร็วที่สุด</p>
      </div>
    </section>

    <section class="section">
      <div class="container contact-layout">
        <div class="contact-form card">
          <div class="card-body">
            <h2 class="form-title">ส่งข้อความถึงเรา</h2>
            <LeadForm source="contact" button-text="ส่งข้อความ" />
          </div>
        </div>

        <aside class="contact-side">
          <div class="side-card">
            <h3>📞 ติดต่อโดยตรง</h3>
            <ul>
              <li>
                <span>โชว์รูมขาย</span>
                <a :href="'tel:' + s('showroom_phone_raw', '038386917')">{{ s('showroom_phone', '038-386-691-710') }}</a>
              </li>
              <li>
                <span>ศูนย์บริการ</span>
                <a :href="'tel:' + s('service_phone_raw', '0892453861')">{{ s('service_phone', '089-245-3861') }}</a>
              </li>
              <li>
                <span>LINE</span>
                <a :href="s('line_url')" target="_blank" rel="noopener">{{ s('line_id', '@cisisuzu') }}</a>
              </li>
              <li>
                <span>เวลาทำการ</span>
                <strong>{{ s('sales_hours', 'จันทร์ – เสาร์ 08:30 – 17:00 น.') }}</strong>
              </li>
              <li>
                <span>ที่อยู่</span>
                <strong>{{ s('address') }}</strong>
              </li>
            </ul>
          </div>

          <div class="side-card social-card">
            <h3>ติดตามเรา</h3>
            <div class="side-socials">
              <a :href="s('facebook_url')" target="_blank" rel="noopener" class="btn btn-dark btn-sm">Facebook</a>
              <a :href="s('line_url')" target="_blank" rel="noopener" class="btn btn-sm" style="background: #06c755; color: #fff">LINE</a>
              <a :href="s('youtube_url')" target="_blank" rel="noopener" class="btn btn-sm" style="background: #ff0000; color: #fff">YouTube</a>
            </div>
          </div>
        </aside>
      </div>
    </section>

    <section class="section section-alt">
      <div class="container">
        <SectionHeading kicker="OUR BRANCHES" title="สาขาทั้งหมด" sub="โชว์รูมขายและศูนย์บริการในกลุ่มชลบุรีอีซูซุ" />
        <div class="grid grid-3">
          <div v-for="b in branches" :key="b.id ?? b.name" class="card branch-card">
            <div class="branch-card-photo">
              <img v-if="b.photo_url" :src="b.photo_url" :alt="b.name" loading="lazy">
              <div v-else class="placeholder-img" style="font-size: 15px">{{ b.name }}</div>
            </div>
            <div class="card-body">
              <h3 class="card-title">{{ b.name }}</h3>
              <p class="card-text">{{ b.address }}</p>
              <ul class="branch-meta">
                <li v-if="b.phone_showroom">โชว์รูม: <a :href="'tel:' + b.phone_showroom.replace(/-/g, '')">{{ b.phone_showroom }}</a></li>
                <li v-if="b.phone_service">ศูนย์บริการ: <a :href="'tel:' + b.phone_service.replace(/-/g, '')">{{ b.phone_service }}</a></li>
                <li v-if="b.line_id">LINE: <a :href="b.line_url" target="_blank" rel="noopener">{{ b.line_id }}</a></li>
                <li v-if="b.sales_hours">เปิด: {{ b.sales_hours }}</li>
              </ul>
              <a v-if="b.map_url" :href="b.map_url" class="link-more" target="_blank" rel="noopener">
                📍 เปิดแผนที่ <span>→</span>
              </a>
            </div>
          </div>
        </div>
        <div v-if="!branches.length" class="empty-state">ยังไม่มีข้อมูลสาขา</div>
      </div>
    </section>
  </div>
</template>

<style scoped>
.contact-layout {
  display: grid;
  grid-template-columns: 1.3fr 1fr;
  gap: 32px;
  align-items: start;
}

.form-title {
  font-size: 24px;
  margin-bottom: 18px;
}

.contact-form {
  padding: 10px;
}

.side-card {
  background: #fff;
  border-radius: var(--radius);
  box-shadow: var(--shadow);
  padding: 24px 26px;
  margin-bottom: 20px;
}

.side-card h3 {
  font-size: 18px;
  margin-bottom: 14px;
}

.side-card ul {
  list-style: none;
  padding: 0;
  margin: 0;
  display: flex;
  flex-direction: column;
  gap: 12px;
}

.side-card li {
  display: flex;
  flex-direction: column;
  font-size: 15px;
}

.side-card li span {
  color: var(--gray);
  font-size: 13.5px;
}

.side-card li a,
.side-card li strong {
  color: var(--ink);
  font-weight: 600;
}

.side-card li a:hover {
  color: var(--isuzu-red);
}

.side-socials {
  display: flex;
  gap: 10px;
  flex-wrap: wrap;
}

.branch-card-photo {
  aspect-ratio: 16 / 9;
  overflow: hidden;
  background: #1c1f25;
}

.branch-card-photo img {
  width: 100%;
  height: 100%;
  object-fit: cover;
}

.branch-meta {
  list-style: none;
  padding: 0;
  margin: 12px 0 14px;
  display: flex;
  flex-direction: column;
  gap: 6px;
  font-size: 14.5px;
  color: var(--gray);
}

.branch-meta a {
  color: var(--isuzu-red);
  font-weight: 600;
}

@media (max-width: 900px) {
  .contact-layout {
    grid-template-columns: 1fr;
  }
}
</style>
