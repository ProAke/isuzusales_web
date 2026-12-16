<script setup lang="ts">
defineProps<{
  promo: {
    title: string
    badge?: string | null
    description?: string | null
    image_url?: string | null
  }
}>()
</script>

<template>
  <article class="card promo-card">
    <div class="card-media promo-media">
      <img v-if="promo.image_url" :src="promo.image_url" :alt="promo.title" loading="lazy">
      <div v-else class="placeholder-img">{{ promo.title }}</div>
      <span v-if="promo.badge" class="promo-badge">{{ promo.badge }}</span>
    </div>
    <div class="card-body">
      <h3 class="card-title">{{ promo.title }}</h3>
      <p class="card-text">{{ promo.description }}</p>
      <NuxtLink to="/finance" class="link-more promo-cta">
        คำนวณค่างวด <span>→</span>
      </NuxtLink>
    </div>
  </article>
</template>

<style scoped>
.promo-media {
  position: relative;
  aspect-ratio: 1 / 1;
}

.promo-badge {
  position: absolute;
  top: 12px;
  left: 12px;
  background: var(--isuzu-red);
  color: #fff;
  font-family: 'Kanit', sans-serif;
  font-weight: 600;
  font-size: 14px;
  padding: 5px 14px;
  border-radius: 999px;
  box-shadow: 0 6px 16px rgba(226, 0, 26, 0.4);
}

.promo-cta {
  margin-top: 12px;
  display: inline-flex;
}
</style>
