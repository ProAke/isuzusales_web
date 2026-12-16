<script setup lang="ts">
const props = defineProps<{
  category: string
  kicker: string
  title: string
  sub: string
  heroImage?: string
}>()

const { data: vehicles } = useApiList(
  `vehicles-${props.category}`,
  `/api/vehicles?category=${props.category}`
)

useSeoMeta({
  title: `${props.title} | อีซูซุ เซลส์`,
  description: props.sub
})
</script>

<template>
  <div>
    <section
      class="page-hero"
      :style="heroImage ? { '--hero-img': `url('${heroImage}')` } : {}"
    >
      <div class="container">
        <div class="breadcrumb">
          <NuxtLink to="/">หน้าแรก</NuxtLink>
          <span>›</span>
          <span>{{ title }}</span>
        </div>
        <span class="section-kicker">{{ kicker }}</span>
        <h1>{{ title }}</h1>
        <p>{{ sub }}</p>
      </div>
    </section>

    <section class="section">
      <div class="container">
        <div class="grid grid-3">
          <VehicleCard v-for="v in vehicles" :key="v.slug" :vehicle="v" />
        </div>
        <div v-if="!vehicles.length" class="empty-state">
          ยังไม่มีรถรุ่นนี้ในขณะนี้ –
          <NuxtLink to="/contact" style="color: var(--isuzu-red)">ติดต่อเรา</NuxtLink>
        </div>

        <div class="listing-cta">
          <div>
            <h3>สนใจรถรุ่นนี้?</h3>
            <p>นัดหมายทดลองขับ หรือขอใบเสนอราคาฟรี ไม่มีค่าใช้จ่าย</p>
          </div>
          <NuxtLink to="/contact" class="btn btn-primary">ขอใบเสนอราคา</NuxtLink>
        </div>
      </div>
    </section>
  </div>
</template>

<style scoped>
.listing-cta {
  margin-top: 44px;
  background: linear-gradient(120deg, #17191e, #2c313a);
  color: #fff;
  border-radius: var(--radius);
  padding: 30px 34px;
  display: flex;
  align-items: center;
  justify-content: space-between;
  gap: 18px;
  flex-wrap: wrap;
}

.listing-cta h3 {
  margin: 0 0 4px;
  font-size: 22px;
}

.listing-cta p {
  margin: 0;
  color: var(--gray-2);
}
</style>
