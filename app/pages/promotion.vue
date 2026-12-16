<script setup lang="ts">
const { data: promotions } = useApiList('promotions-all', '/api/promotions')

useSeoMeta({
  title: 'โปรโมชั่น / รีวิว | อีซูซุ เซลส์',
  description: 'โปรโมชั่น อัตราดอกเบี้ยพิเศษ และข้อเสนอสุดคุ้มสำหรับรถยนต์อีซูซุทุกรุ่น'
})
</script>

<template>
  <div>
    <section
      class="page-hero"
      style="--hero-img: url('https://static.wixstatic.com/media/ff189e_3b372c85400f41659de48aa3367c4b6d~mv2.jpg')"
    >
      <div class="container">
        <div class="breadcrumb">
          <NuxtLink to="/">หน้าแรก</NuxtLink><span>›</span><span>โปรโมชั่น</span>
        </div>
        <span class="section-kicker">PROMOTIONS</span>
        <h1>โปรโมชั่น / รีวิว</h1>
        <p>ข้อเสนอพิเศษ อัตราดอกเบี้ย และค่างวดสุดคุ้ม อัปเดตจากทางโชว์รูมทุกเดือน</p>
      </div>
    </section>

    <section class="section">
      <div class="container">
        <div class="grid grid-3">
          <PromoCard v-for="p in promotions" :key="p.title" :promo="p" />
        </div>
        <div v-if="!promotions.length" class="empty-state">ยังไม่มีโปรโมชั่นในขณะนี้</div>

        <div class="promo-note">
          <div>
            <h3>ต้องการรู้ค่างวดจริง?</h3>
            <p>ใช้เครื่องมือคำนวณค่างวดออนไลน์ฟรี หรือให้ที่ปรึกษาการขายของเราติดต่อกลับ</p>
          </div>
          <div class="promo-note-actions">
            <NuxtLink to="/finance" class="btn btn-primary">คำนวณค่างวด</NuxtLink>
            <NuxtLink to="/contact" class="btn btn-dark">ขอข้อเสนอพิเศษ</NuxtLink>
          </div>
        </div>
      </div>
    </section>
  </div>
</template>

<style scoped>
.promo-note {
  margin-top: 44px;
  background: #fff;
  border: 1.5px solid var(--line);
  border-radius: var(--radius);
  padding: 30px 34px;
  display: flex;
  align-items: center;
  justify-content: space-between;
  gap: 18px;
  flex-wrap: wrap;
  box-shadow: var(--shadow);
}

.promo-note h3 {
  margin: 0 0 4px;
  font-size: 22px;
}

.promo-note p {
  margin: 0;
  color: var(--gray);
}

.promo-note-actions {
  display: flex;
  gap: 12px;
  flex-wrap: wrap;
}
</style>
