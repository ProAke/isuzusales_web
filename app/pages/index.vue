<script setup lang="ts">
const { data: settings } = useSettings()
const { data: categories } = useApiList('home-categories', '/api/categories')
const { data: vehicles } = useApiList('home-vehicles', '/api/vehicles?featured=1')
const { data: promotions } = useApiList('home-promotions', '/api/promotions')
const { data: news } = useApiList('home-news', '/api/news?limit=3')
const { data: branches } = useApiList('home-branches', '/api/branches')

const services = [
  {
    title: 'SERVICE',
    label: 'บริการหลังการขาย',
    text: 'กด...เพื่อนัดหมายเข้ารับบริการ ตรวจเช็คสภาพรถโดยช่างผู้ชำนาญการอีซูซุ',
    to: '/services',
    image:
      'https://static.wixstatic.com/media/071634_4c5e15e7d2ec4a75895a11f3f579779e~mv2.png'
  },
  {
    title: 'FINANCIAL',
    label: 'สินเชื่อรถยนต์',
    text: 'กด...เพื่อคำนวณค่างวดและขออนุมัติสินเชื่อ ดอกเบี้ยพิเศษเฉพาะที่นี่',
    to: '/finance',
    image:
      'https://static.wixstatic.com/media/071634_4e38f87e0173482da131665eec66357f~mv2.jpg'
  },
  {
    title: 'ONLINE SHOP',
    label: 'ช้อปออนไลน์',
    text: 'ช้อปสินค้า อะไหล่แท้ และของแต่งอีซูซุออนไลน์ ส่งตรงถึงบ้าน',
    to: '/shop',
    image:
      'https://static.wixstatic.com/media/4db7e2_cab2793074064f2b946b2eeca47147b9~mv2.jpg'
  }
]

function s(key: string, fallback = '') {
  return settings.value?.[key] || fallback
}

useSeoMeta({
  title: () => s('site_name', 'อีซูซุ เซลส์ | กลุ่มชลบุรีอีซูซุ') + ' – ศูนย์จำหน่ายและบริการอีซูซุ',
  description:
    'รถปิกอัพอีซูซุ D-Max รถอเนกประสงค์ MU-X รถบรรทุก โปรโมชั่น ข่าวสาร นัดหมายบริการ และคำนวณค่างวด – กลุ่มชลบุรีอีซูซุ'
})
</script>

<template>
  <div>
    <!-- ============ HERO ============ -->
    <section
      class="hero"
      :style="{ backgroundImage: `linear-gradient(90deg, rgba(8,9,12,.88) 0%, rgba(8,9,12,.45) 55%, rgba(8,9,12,.15) 100%), url('${s('hero_image')}')` }"
    >
      <div class="container hero-inner">
        <span class="hero-kicker">ISUZU OFFICIAL DEALER</span>
        <h1>{{ s('hero_title', 'อีซูซุทุกรุ่น พร้อมข้อเสนอที่คุ้มค่าที่สุด') }}</h1>
        <p>{{ s('hero_subtitle', 'รถปิกอัพ D-Max • รถอเนกประสงค์ MU-X • รถบรรทุก – พร้อมศูนย์บริการมาตรฐานอีซูซุ') }}</p>
        <div class="hero-cta">
          <NuxtLink to="/pickup" class="btn btn-primary">ดูรถปิกอัพ</NuxtLink>
          <NuxtLink to="/promotion" class="btn btn-light">โปรโมชั่นล่าสุด</NuxtLink>
        </div>
        <div class="hero-stats">
          <div class="stat">
            <strong>3</strong>
            <span>บริษัทในกลุ่ม</span>
          </div>
          <div class="stat">
            <strong>7+</strong>
            <span>สาขาใกล้บ้านคุณ</span>
          </div>
          <div class="stat">
            <strong>ครบ</strong>
            <span>ขาย • บริการ • อะไหล่</span>
          </div>
        </div>
      </div>
    </section>

    <!-- ============ CATEGORIES ============ -->
    <section class="section">
      <div class="container">
        <SectionHeading
          kicker="OUR VEHICLES"
          title="เลือกรถในฝันของคุณ"
          sub="รถยนต์อีซูซุครบทุกเซกเมนต์ พร้อมทีมที่ปรึกษาการขายผู้เชี่ยวชาญ"
        />
        <div class="grid grid-3 category-grid">
          <NuxtLink
            v-for="cat in categories"
            :key="cat.key"
            :to="cat.page"
            class="category-card"
          >
            <div class="category-logo">
              <img v-if="cat.logo_url" :src="cat.logo_url" :alt="cat.label" loading="lazy">
              <strong v-else>{{ cat.label }}</strong>
            </div>
            <div class="category-foot">
              <span>{{ cat.label }}</span>
              <i>ดูรุ่นรถทั้งหมด →</i>
            </div>
          </NuxtLink>
        </div>
      </div>
    </section>

    <!-- ============ FEATURED VEHICLES ============ -->
    <section class="section section-alt">
      <div class="container">
        <SectionHeading kicker="POPULAR MODELS" title="รุ่นรถอีซูซุยอดนิยม">
          <template #action>
            <NuxtLink to="/pickup" class="link-more">ดูรถทั้งหมด <span>→</span></NuxtLink>
          </template>
        </SectionHeading>
        <div class="grid grid-4">
          <VehicleCard v-for="v in vehicles" :key="v.slug" :vehicle="v" />
        </div>
        <div v-if="!vehicles.length" class="empty-state">ยังไม่มีรถที่แสดงในขณะนี้</div>
      </div>
    </section>

    <!-- ============ PROMOTIONS ============ -->
    <section class="section">
      <div class="container">
        <SectionHeading
          kicker="PROMOTIONS"
          title="โปรโมชั่น / รีวิว"
          sub="ข้อเสนอพิเศษ อัตราดอกเบี้ย และค่างวดสุดคุ้มจากทางโชว์รูม"
        >
          <template #action>
            <NuxtLink to="/promotion" class="link-more">โปรโมชั่นทั้งหมด <span>→</span></NuxtLink>
          </template>
        </SectionHeading>
        <div class="grid grid-3">
          <PromoCard v-for="p in promotions.slice(0, 3)" :key="p.title" :promo="p" />
        </div>
        <div v-if="!promotions.length" class="empty-state">ยังไม่มีโปรโมชั่นในขณะนี้</div>
      </div>
    </section>

    <!-- ============ NEWS ============ -->
    <section class="section section-alt">
      <div class="container">
        <SectionHeading kicker="NEWS & ACTIVITIES" title="ข่าวสารและกิจกรรม">
          <template #action>
            <NuxtLink to="/news" class="link-more">ข่าวทั้งหมด <span>→</span></NuxtLink>
          </template>
        </SectionHeading>
        <div class="grid grid-3">
          <NewsCard v-for="n in news" :key="n.slug" :article="n" />
        </div>
        <div v-if="!news.length" class="empty-state">ยังไม่มีข่าวสารในขณะนี้</div>
      </div>
    </section>

    <!-- ============ SERVICES ============ -->
    <section class="section">
      <div class="container">
        <SectionHeading kicker="OUR SERVICES" title="บริการของเรา" sub="ครบวงจรทั้งก่อนและหลังการขาย" />
        <div class="grid grid-3">
          <NuxtLink v-for="svc in services" :key="svc.title" :to="svc.to" class="card service-card">
            <div class="service-media">
              <img :src="svc.image" :alt="svc.title" loading="lazy">
            </div>
            <div class="card-body">
              <span class="card-tag">{{ svc.label }}</span>
              <h3 class="card-title">{{ svc.title }}</h3>
              <p class="card-text">{{ svc.text }}</p>
              <span class="link-more">กดเพื่อใช้บริการ <span>→</span></span>
            </div>
          </NuxtLink>
        </div>
      </div>
    </section>

    <!-- ============ BRANCHES ============ -->
    <section class="section section-dark branches-section">
      <div class="container">
        <SectionHeading kicker="BRANCHES" title="สาขาใกล้บ้านคุณ" sub="โชว์รูมขายและศูนย์บริการอีซูซุในกลุ่มชลบุรีอีซูซุ" >
          <template #action>
            <NuxtLink to="/contact" class="btn btn-outline btn-sm">ติดต่อเรา</NuxtLink>
          </template>
        </SectionHeading>
        <div class="branches-grid">
          <a
            v-for="b in branches"
            :key="b.id ?? b.name"
            :href="b.map_url || '#'"
            class="branch-chip"
            target="_blank"
            rel="noopener"
          >
            <div class="branch-photo">
              <img v-if="b.photo_url" :src="b.photo_url" :alt="b.name" loading="lazy">
              <div v-else class="placeholder-img" style="font-size: 14px">{{ b.name }}</div>
            </div>
            <div class="branch-info">
              <h4>{{ b.name }}</h4>
              <p>{{ b.address }}</p>
              <span class="branch-phone" v-if="b.phone_showroom">โชว์รูม {{ b.phone_showroom }}</span>
            </div>
          </a>
        </div>
        <div class="map-banner">
          <img :src="s('map_image')" alt="แผนที่สาขา" loading="lazy">
        </div>
      </div>
    </section>

    <!-- ============ CTA ============ -->
    <section class="cta-band">
      <div class="container cta-inner">
        <div>
          <h2>พร้อมเป็นเจ้าของอีซูซุคันใหม่แล้วหรือยัง?</h2>
          <p>นัดหมายทดลองขับ หรือขอคำปรึกษาจากที่ปรึกษาการขายของเราได้ฟรี</p>
        </div>
        <div class="cta-actions">
          <a :href="'tel:' + s('showroom_phone_raw', '038386917')" class="btn btn-light">โทร {{ s('showroom_phone', '038-386-691-710') }}</a>
          <NuxtLink to="/contact" class="btn btn-dark">ติดต่อเรา</NuxtLink>
        </div>
      </div>
    </section>
  </div>
</template>

<style scoped>
/* ---------- Hero ---------- */
.hero {
  min-height: 540px;
  display: flex;
  align-items: center;
  background-color: #0d0e12;
  background-size: cover;
  background-position: center;
  color: #fff;
  padding: 70px 0;
}

.hero-inner {
  max-width: 720px;
}

.hero-kicker {
  display: inline-block;
  font-family: 'Kanit', sans-serif;
  color: #ff6b6b;
  letter-spacing: 0.24em;
  font-size: 13px;
  font-weight: 600;
  margin-bottom: 12px;
}

.hero h1 {
  font-size: clamp(32px, 5vw, 54px);
  font-weight: 700;
  line-height: 1.2;
  margin-bottom: 14px;
  text-shadow: 0 4px 24px rgba(0, 0, 0, 0.4);
}

.hero p {
  font-size: 18px;
  color: rgba(255, 255, 255, 0.88);
  margin-bottom: 28px;
}

.hero-cta {
  display: flex;
  gap: 14px;
  flex-wrap: wrap;
}

.hero-stats {
  display: flex;
  gap: 34px;
  margin-top: 44px;
  flex-wrap: wrap;
}

.stat {
  display: flex;
  flex-direction: column;
  border-left: 3px solid var(--isuzu-red);
  padding-left: 14px;
}

.stat strong {
  font-family: 'Kanit', sans-serif;
  font-size: 28px;
  font-weight: 700;
  line-height: 1.1;
}

.stat span {
  font-size: 13.5px;
  color: rgba(255, 255, 255, 0.7);
}

/* ---------- Categories ---------- */
.category-card {
  position: relative;
  display: flex;
  flex-direction: column;
  justify-content: space-between;
  min-height: 190px;
  border-radius: var(--radius);
  overflow: hidden;
  background: linear-gradient(135deg, #17191e 0%, #2a2e36 55%, #3d434e 100%);
  color: #fff;
  padding: 26px;
  box-shadow: var(--shadow);
  transition: transform 0.25s ease, box-shadow 0.25s ease;
}

.category-card::after {
  content: '';
  position: absolute;
  right: -40px;
  top: -40px;
  width: 150px;
  height: 150px;
  background: radial-gradient(circle, rgba(226, 0, 26, 0.5), transparent 70%);
  opacity: 0;
  transition: opacity 0.3s ease;
}

.category-card:hover {
  transform: translateY(-6px);
  box-shadow: var(--shadow-hover);
}

.category-card:hover::after {
  opacity: 1;
}

.category-logo {
  display: flex;
  align-items: center;
  min-height: 64px;
}

.category-logo img {
  max-height: 60px;
  width: auto;
  object-fit: contain;
  filter: brightness(0) invert(1);
}

.category-foot {
  display: flex;
  align-items: center;
  justify-content: space-between;
  border-top: 1px solid rgba(255, 255, 255, 0.16);
  padding-top: 14px;
  font-family: 'Kanit', sans-serif;
}

.category-foot span {
  font-size: 18px;
  font-weight: 600;
}

.category-foot i {
  font-style: normal;
  font-size: 13.5px;
  color: #ff8a8a;
}

/* ---------- Services ---------- */
.service-card {
  display: flex;
  flex-direction: column;
}

.service-media {
  aspect-ratio: 16 / 9;
  overflow: hidden;
  background: #1c1f25;
}

.service-media img {
  width: 100%;
  height: 100%;
  object-fit: cover;
  transition: transform 0.4s ease;
}

.service-card:hover .service-media img {
  transform: scale(1.06);
}

.service-card .link-more {
  margin-top: 12px;
}

/* ---------- Branches ---------- */
.branches-grid {
  display: grid;
  grid-template-columns: repeat(3, 1fr);
  gap: 20px;
}

.branch-chip {
  display: flex;
  gap: 14px;
  background: rgba(255, 255, 255, 0.05);
  border: 1px solid rgba(255, 255, 255, 0.1);
  border-radius: var(--radius);
  padding: 12px;
  transition: all 0.22s ease;
}

.branch-chip:hover {
  background: rgba(255, 255, 255, 0.1);
  transform: translateY(-4px);
  border-color: rgba(226, 0, 26, 0.6);
}

.branch-photo {
  width: 96px;
  height: 96px;
  flex-shrink: 0;
  border-radius: 10px;
  overflow: hidden;
}

.branch-photo img {
  width: 100%;
  height: 100%;
  object-fit: cover;
}

.branch-info h4 {
  font-size: 15.5px;
  color: #fff;
  margin-bottom: 4px;
}

.branch-info p {
  font-size: 13px;
  color: var(--gray-2);
  margin: 0 0 6px;
  display: -webkit-box;
  -webkit-line-clamp: 2;
  -webkit-box-orient: vertical;
  overflow: hidden;
}

.branch-phone {
  font-size: 13px;
  color: #ff8a8a;
  font-weight: 600;
}

.map-banner {
  margin-top: 26px;
  border-radius: var(--radius);
  overflow: hidden;
  max-height: 340px;
}

.map-banner img {
  width: 100%;
  object-fit: cover;
}

/* ---------- CTA ---------- */
.cta-band {
  background: var(--isuzu-red);
  color: #fff;
  padding: 46px 0;
}

.cta-inner {
  display: flex;
  align-items: center;
  justify-content: space-between;
  gap: 24px;
  flex-wrap: wrap;
}

.cta-inner h2 {
  font-size: clamp(22px, 3vw, 30px);
  font-weight: 700;
  margin-bottom: 6px;
}

.cta-inner p {
  margin: 0;
  color: rgba(255, 255, 255, 0.9);
}

.cta-actions {
  display: flex;
  gap: 12px;
  flex-wrap: wrap;
}

@media (max-width: 1024px) {
  .branches-grid {
    grid-template-columns: 1fr 1fr;
  }
}

@media (max-width: 640px) {
  .hero {
    min-height: 460px;
    padding: 54px 0;
  }
  .hero-stats {
    gap: 20px;
  }
  .branches-grid {
    grid-template-columns: 1fr;
  }
}
</style>
