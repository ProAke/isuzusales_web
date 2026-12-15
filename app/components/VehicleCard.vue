<script setup lang="ts">
const props = defineProps<{
  vehicle: {
    name: string
    slug: string
    category?: string
    tagline?: string | null
    image_url?: string | null
    price_from?: string | null
  }
}>()

const categoryLabel: Record<string, string> = {
  pickup: 'รถปิกอัพ',
  suv: 'รถอเนกประสงค์',
  truck: 'รถบรรทุก',
  tractor: 'รถแทรกเตอร์'
}
</script>

<template>
  <article class="card vehicle-card">
    <NuxtLink :to="`/vehicles/${vehicle.slug}`" class="card-media">
      <img
        v-if="vehicle.image_url"
        :src="vehicle.image_url"
        :alt="vehicle.name"
        loading="lazy"
      >
      <div v-else class="placeholder-img">{{ vehicle.name }}</div>
    </NuxtLink>
    <div class="card-body">
      <span v-if="vehicle.category" class="card-tag">{{ categoryLabel[vehicle.category] || vehicle.category }}</span>
      <h3 class="card-title">
        <NuxtLink :to="`/vehicles/${vehicle.slug}`">{{ vehicle.name }}</NuxtLink>
      </h3>
      <p class="card-text">{{ vehicle.tagline }}</p>
      <div class="vehicle-foot">
        <span class="badge-price">{{ vehicle.price_from || 'สอบถามราคา' }}</span>
        <NuxtLink :to="`/vehicles/${vehicle.slug}`" class="link-more">
          ดูรายละเอียด <span>→</span>
        </NuxtLink>
      </div>
    </div>
  </article>
</template>

<style scoped>
.vehicle-foot {
  display: flex;
  align-items: center;
  justify-content: space-between;
  margin-top: 14px;
  gap: 10px;
}

.card-title a:hover {
  color: var(--isuzu-red);
}
</style>
