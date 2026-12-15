<script setup lang="ts">
const props = defineProps<{
  article: {
    title: string
    slug: string
    excerpt?: string | null
    image_url?: string | null
    published_at?: string | null
  }
}>()

const dateText = computed(() => {
  if (!props.article.published_at) return ''
  const d = new Date(props.article.published_at)
  if (Number.isNaN(d.getTime())) return ''
  return d.toLocaleDateString('th-TH', { year: 'numeric', month: 'long', day: 'numeric' })
})
</script>

<template>
  <article class="card news-card">
    <NuxtLink :to="`/news/${article.slug}`" class="card-media">
      <img v-if="article.image_url" :src="article.image_url" :alt="article.title" loading="lazy">
      <div v-else class="placeholder-img">ข่าวสาร</div>
    </NuxtLink>
    <div class="card-body">
      <span class="news-date" v-if="dateText">
        <svg viewBox="0 0 24 24" width="13" height="13" fill="currentColor"><path d="M19 4h-1V2h-2v2H8V2H6v2H5a2 2 0 00-2 2v14a2 2 0 002 2h14a2 2 0 002-2V6a2 2 0 00-2-2zm0 16H5V10h14v10zM5 8V6h14v2H5z"/></svg>
        {{ dateText }}
      </span>
      <h3 class="card-title">
        <NuxtLink :to="`/news/${article.slug}`">{{ article.title }}</NuxtLink>
      </h3>
      <p class="card-text">{{ article.excerpt }}</p>
      <NuxtLink :to="`/news/${article.slug}`" class="link-more">อ่านต่อ <span>→</span></NuxtLink>
    </div>
  </article>
</template>

<style scoped>
.news-date {
  display: inline-flex;
  align-items: center;
  gap: 5px;
  color: var(--gray);
  font-size: 13px;
  margin-bottom: 8px;
}

.card-title a:hover {
  color: var(--isuzu-red);
}
</style>
