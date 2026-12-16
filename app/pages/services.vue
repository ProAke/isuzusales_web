<script setup lang="ts">
const { data: branches } = useApiList('services-branches', '/api/branches')

const branchOptions = computed(() =>
  (branches.value || [])
    .filter((b: any) => b.phone_showroom || b.photo_url)
    .map((b: any) => b.name)
)

const services = [
  {
    title: 'บริการตรวจเช็คสภาพรถ',
    text: 'ตรวจเช็คสภาพรถตามระยะตามมาตรฐานอีซูซุ พร้อมอะไหล่แท้รับประกันคุณภาพ',
    icon: '🔧'
  },
  {
    title: 'บริการซ่อมสีและตัวถัง',
    text: 'ทีมช่างผู้ชำนาการ ซ่อมสีและตัวถังด้วยเครื่องมือทันสมัย งานปราณีต',
    icon: '🎨'
  },
  {
    title: 'บริการนัดหมายล่วงหน้า',
    text: 'จองคิวล่วงหน้าผ่านเว็บไซต์ ไม่ต้องรอคิวนาน ตรงเวลาแน่นอน',
    icon: '📅'
  },
  {
    title: 'บริการรถใช้ระหว่างซ่อม',
    text: 'รถใช้ระหว่างซ่อมสำหรับลูกค้าที่จองคิวล่วงหน้า (เฉพาะสาขาที่กำหนด)',
    icon: '🚗'
  },
  {
    title: 'รับ-ส่งรถถึงที่',
    text: 'บริการรับรถถึงที่สำหรับลูกค้าในเขตพื้นที่รับผิดชอบของสาขา',
    icon: '🚚'
  },
  {
    title: 'ศูนย์อะไหล่แท้อีซูซุ',
    text: 'สั่งอะไหล่แท้จากอีซูซุ ตรวจสอบราคาและรับอะไหล่ที่สาขาได้ทันที',
    icon: '⚙️'
  }
]

useSeoMeta({
  title: 'บริการหลังการขาย | อีซูซุ เซลส์',
  description: 'นัดหมายเข้ารับบริการตรวจเช็คสภาพรถ ซ่อมสีตัวถัง และบริการหลังการขายจากกลุ่มชลบุรีอีซูซุ'
})
</script>

<template>
  <div>
    <section
      class="page-hero"
      style="--hero-img: url('https://static.wixstatic.com/media/071634_4c5e15e7d2ec4a75895a11f3f579779e~mv2.png')"
    >
      <div class="container">
        <div class="breadcrumb">
          <NuxtLink to="/">หน้าแรก</NuxtLink><span>›</span><span>บริการ</span>
        </div>
        <span class="section-kicker">SERVICE</span>
        <h1>บริการหลังการขาย</h1>
        <p>ศูนย์บริการมาตรฐานอีซูซุ พร้อมช่างผู้ชำนาการและอะไหล่แท้ ดูแลรถของคุณเหมือนรถเรา</p>
      </div>
    </section>

    <section class="section section-alt">
      <div class="container">
        <SectionHeading kicker="OUR SERVICES" title="บริการครบวงจร" />
        <div class="grid grid-3">
          <div v-for="svc in services" :key="svc.title" class="card service-item">
            <div class="card-body">
              <span class="svc-icon">{{ svc.icon }}</span>
              <h3 class="card-title">{{ svc.title }}</h3>
              <p class="card-text">{{ svc.text }}</p>
            </div>
          </div>
        </div>
      </div>
    </section>

    <section class="section">
      <div class="container booking-layout">
        <div class="booking-info">
          <SectionHeading kicker="BOOKING" title="นัดหมายเข้ารับบริการ" sub="กรอกข้อมูลด้านล่าง ทีมงานจะติดต่อกลับเพื่อยืนยันคิวนัดหมาย" />
          <ul class="booking-list">
            <li>☎ โชว์รูม <a href="tel:038386917">038-386-691-710</a></li>
            <li>☎ ศูนย์บริการ <a href="tel:0892453861">089-245-3861</a></li>
            <li>💬 LINE <a href="https://line.me/R/ti/p/@qpn6186n" target="_blank" rel="noopener">@cisisuzu</a></li>
            <li>🕗 รับแจ้งซ่อม 07:00 น. เป็นต้นไป</li>
          </ul>
        </div>

        <div class="booking-form card">
          <div class="card-body">
            <LeadForm
              source="service"
              subject="นัดหมายเข้ารับบริการ"
              button-text="นัดหมายเข้ารับบริการ"
              :branch-options="branchOptions"
              :show-service-fields="true"
            />
          </div>
        </div>
      </div>
    </section>
  </div>
</template>

<style scoped>
.service-item .svc-icon {
  font-size: 34px;
  display: block;
  margin-bottom: 10px;
}

.booking-layout {
  display: grid;
  grid-template-columns: 1fr 1.2fr;
  gap: 40px;
  align-items: start;
}

.booking-list {
  list-style: none;
  padding: 0;
  margin: 10px 0 0;
  display: flex;
  flex-direction: column;
  gap: 12px;
  font-size: 16px;
  color: var(--gray);
}

.booking-list a {
  color: var(--isuzu-red);
  font-weight: 600;
}

.booking-form {
  padding: 8px;
}

@media (max-width: 900px) {
  .booking-layout {
    grid-template-columns: 1fr;
  }
}
</style>
