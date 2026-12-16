<script setup lang="ts">
const route = useRoute()
const slug = String(route.params.slug)

const { data } = useAsyncData(
  `vehicle-${slug}`,
  async () => {
    try {
      const res: any = await $fetch(`/api/vehicles?slug=${encodeURIComponent(slug)}`)
      return res?.data?.[0] ?? null
    } catch {
      return null
    }
  },
  { default: () => null }
)

const vehicle = computed(() => data.value)

useSeoMeta({
  title: () => (vehicle.value ? `${vehicle.value.name} | อีซูซุ เซลส์` : 'รายละเอียดรถ | อีซูซุ เซลส์'),
  description: () => vehicle.value?.tagline || vehicle.value?.description?.slice(0, 150) || ''
})

const categoryLabel: Record<string, string> = {
  pickup: 'รถปิกอัพ',
  suv: 'รถอเนกประสงค์',
  truck: 'รถบรรทุก',
  tractor: 'รถแทรกเตอร์'
}

const categoryPage: Record<string, { to: string; label: string }> = {
  pickup: { to: '/pickup', label: 'รถปิกอัพอีซูซุ' },
  suv: { to: '/mu-x', label: 'รถอเนกประสงค์อีซูซุ' },
  truck: { to: '/truck', label: 'รถบรรทุกอีซูซุ' },
  tractor: { to: '/tractor', label: 'รถแทรกเตอร์อีซูซุ' }
}
</script>

<template>
  <div>
    <div v-if="!vehicle" class="section">
      <div class="container">
        <div class="empty-state">
          ไม่พบรุกรถที่คุณค้นหา –
          <NuxtLink to="/" style="color: var(--isuzu-red)">กลับหน้าแรก</NuxtLink>
        </div>
      </div>
    </div>

    <template v-else>
      <section class="page-hero vehicle-hero" :style="{ '--hero-img': vehicle.image_url ? `url('${vehicle.image_url}')` : '' }">
        <div class="container">
          <div class="breadcrumb">
            <NuxtLink to="/">หน้าแรก</NuxtLink>
            <span>›</span>
            <NuxtLink v-if="categoryPage[vehicle.category]" :to="categoryPage[vehicle.category].to">
              {{ categoryPage[vehicle.category].label }}
            </NuxtLink>
            <span v-if="categoryPage[vehicle.category]">›</span>
            <span>{{ vehicle.name }}</span>
          </div>
          <span class="section-kicker">{{ categoryLabel[vehicle.category] }}</span>
          <h1>{{ vehicle.name }}</h1>
          <p>{{ vehicle.tagline }}</p>
        </div>
      </section>

      <section class="section">
        <div class="container vehicle-layout">
          <div class="vehicle-media card">
            <img v-if="vehicle.image_url" :src="vehicle.image_url" :alt="vehicle.name">
            <div v-else class="placeholder-img" style="min-height: 320px">{{ vehicle.name }}</div>
          </div>

          <div class="vehicle-detail">
            <h2>{{ vehicle.name }}</h2>
            <span class="card-tag">{{ categoryLabel[vehicle.category] }}</span>
            <p class="vehicle-tagline">{{ vehicle.tagline }}</p>
            <p class="vehicle-desc">{{ vehicle.description }}</p>

            <div class="price-box">
              <span>ราคาเริ่มต้น</span>
              <strong>{{ vehicle.price_from || 'สอบถามราคา' }}</strong>
            </div>

            <div class="vehicle-actions">
              <NuxtLink to="/contact" class="btn btn-primary">ขอใบเสนอราคา</NuxtLink>
              <NuxtLink to="/finance" class="btn btn-outline">คำนวณค่างวด</NuxtLink>
            </div>

            <ul class="contact-quick">
              <li>☎ โชว์รูม <a href="tel:038386917">038-386-691-710</a></li>
              <li>💬 LINE <a href="https://line.me/R/ti/p/@qpn6186n" target="_blank" rel="noopener">@cisisuzu</a></li>
            </ul>
          </div>
        </div>
      </section>
    </template>
  </div>
</template>

<style scoped>
.vehicle-hero {
  background-position: center 40%;
}

.vehicle-layout {
  display: grid;
  grid-template-columns: 1.15fr 1fr;
  gap: 40px;
  align-items: start;
}

.vehicle-media {
  overflow: hidden;
}

.vehicle-media img {
  width: 100%;
  object-fit: cover;
}

.vehicle-detail h2 {
  font-size: 30px;
  font-weight: 700;
  margin-bottom: 8px;
}

.vehicle-tagline {
  font-family: 'Kanit', sans-serif;
  color: var(--isuzu-red);
  font-size: 18px;
  font-weight: 500;
  margin-top: 10px;
}

.vehicle-desc {
  color: var(--gray);
  font-size: 16.5px;
}

.price-box {
  background: var(--isuzu-red-soft);
  border: 1.5px solid #ffd7db;
  border-radius: var(--radius-sm);
  padding: 16px 20px;
  margin: 22px 0;
  display: flex;
  flex-direction: column;
}

.price-box span {
  font-size: 14px;
  color: var(--gray);
}

.price-box strong {
  font-family: 'Kanit', sans-serif;
  font-size: 26px;
  color: var(--isuzu-red);
}

.vehicle-actions {
  display: flex;
  gap: 12px;
  flex-wrap: wrap;
}

.contact-quick {
  list-style: none;
  padding: 0;
  margin: 26px 0 0;
  display: flex;
  gap: 22px;
  flex-wrap: wrap;
  font-size: 15px;
  color: var(--gray);
}

.contact-quick a {
  color: var(--ink);
  font-weight: 600;
}

.contact-quick a:hover {
  color: var(--isuzu-red);
}

@media (max-width: 900px) {
  .vehicle-layout {
    grid-template-columns: 1fr;
  }
}
</style>
