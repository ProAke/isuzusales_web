<script setup lang="ts">
const { data: settings } = useSettings()
const { data: branches } = useApiList('about-branches', '/api/branches')

const milestones = [
  { year: 'ผู้จำหน่าย', title: 'อีซูซุอย่างเป็นทางการ', text: 'กลุ่มบริษัทในเครือชลบุรีอีซูซุ ให้บริการด้านรถยนต์อีซูซุครบวงจร' },
  { year: '3 บริษัท', title: 'ชลบุรี • กรุงเทพฯ • ระยอง', text: 'ครอบคลุมพื้นที่หลัก พร้อมสาขาให้บริการหลายแห่งใกล้บ้านคุณ' },
  { year: 'ครบวงจร', title: 'ขาย • บริการ • อะไหล่', text: 'ตั้งแต่การจำหน่ายรถยนต์ใหม่ ศูนย์บริการซ่อมบำรุง ไปจนถึงสินเชื่อและประกันภัย' }
]

useSeoMeta({
  title: 'เกี่ยวกับเรา | อีซูซุ เซลส์',
  description: 'กลุ่มชลบุรีอีซูซุ – ผู้จำหน่ายรถยนต์อีซูซุอย่างเป็นทางการ ชลบุรี กรุงเทพฯ และระยอง'
})
</script>

<template>
  <div>
    <section
      class="page-hero"
      style="--hero-img: url('https://static.wixstatic.com/media/071634_1055a1b2b0e14ec4a47e28893f2ee465~mv2.jpg')"
    >
      <div class="container">
        <div class="breadcrumb">
          <NuxtLink to="/">หน้าแรก</NuxtLink><span>›</span><span>เกี่ยวกับเรา</span>
        </div>
        <span class="section-kicker">ABOUT US</span>
        <h1>เกี่ยวกับเรา</h1>
        <p>กลุ่มชลบุรีอีซูซุ – ผู้จำหน่ายและศูนย์บริการรถยนต์อีซูซุอย่างเป็นทางการ</p>
      </div>
    </section>

    <section class="section section-alt">
      <div class="container about-layout">
        <div class="about-text">
          <SectionHeading kicker="WHO WE ARE" title="ศูนย์จำหน่ายและบริการอีซูซุอย่างเป็นทางการ" />
          <p class="lead">{{ settings?.about_text }}</p>
          <p>
            เรามุ่งมั่นส่งมอบประสบการณ์ที่ดีที่สุดให้แก่ลูกค้า ตั้งแต่การเลือกซื้อรถ
            ไปจนถึงการดูแลหลังการขายด้วยอะไหล่แท้และช่างผู้ชำนาการการตามมาตรฐานอีซูซุ
            พร้อมข้อเสนอทางการเงินที่คุ้มค่าในทุกช่วงเวลา
          </p>
          <div class="about-cta">
            <NuxtLink to="/contact" class="btn btn-primary">ติดต่อเรา</NuxtLink>
            <NuxtLink to="/services" class="btn btn-outline">นัดหมายบริการ</NuxtLink>
          </div>
        </div>
        <div class="about-photo card">
          <img
            src="https://static.wixstatic.com/media/071634_bc7dc133d5084bf591006eb49d8532f5~mv2.jpg"
            alt="โชว์รูมอีซูซุ"
            loading="lazy"
          >
        </div>
      </div>
    </section>

    <section class="section">
      <div class="container">
        <SectionHeading kicker="MILESTONES" title="ทำไมต้องกลุ่มชลบุรีอีซูซุ" />
        <div class="grid grid-3">
          <div v-for="m in milestones" :key="m.title" class="card milestone">
            <div class="card-body">
              <span class="ms-year">{{ m.year }}</span>
              <h3 class="card-title">{{ m.title }}</h3>
              <p class="card-text">{{ m.text }}</p>
            </div>
          </div>
        </div>
      </div>
    </section>

    <section class="section section-alt">
      <div class="container">
        <SectionHeading kicker="OUR COMPANIES" title="บริษัทในกลุ่ม" />
        <div class="grid grid-3">
          <div v-for="b in (branches || []).filter((x: any) => x.photo_url)" :key="b.id ?? b.name" class="card">
            <div class="card-media">
              <img :src="b.photo_url" :alt="b.name" loading="lazy">
            </div>
            <div class="card-body">
              <span class="card-tag">{{ b.company }}</span>
              <h3 class="card-title">{{ b.name }}</h3>
              <p class="card-text">{{ b.address }}</p>
            </div>
          </div>
        </div>
      </div>
    </section>
  </div>
</template>

<style scoped>
.about-layout {
  display: grid;
  grid-template-columns: 1.2fr 1fr;
  gap: 40px;
  align-items: center;
}

.about-text .lead {
  font-size: 17.5px;
  color: var(--ink-2);
}

.about-text p {
  color: var(--gray);
}

.about-cta {
  display: flex;
  gap: 12px;
  margin-top: 22px;
  flex-wrap: wrap;
}

.about-photo {
  overflow: hidden;
}

.about-photo img {
  width: 100%;
  object-fit: cover;
}

.ms-year {
  display: inline-block;
  font-family: 'Kanit', sans-serif;
  color: var(--isuzu-red);
  font-weight: 700;
  font-size: 15px;
  margin-bottom: 6px;
}

@media (max-width: 900px) {
  .about-layout {
    grid-template-columns: 1fr;
  }
}
</style>
