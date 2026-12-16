<script setup lang="ts">
const route = useRoute()
const slug = String(route.params.slug)

const { data: article } = useAsyncData(
  `news-${slug}`,
  async () => {
    try {
      const res: any = await $fetch(`/api/news?slug=${encodeURIComponent(slug)}`)
      return res?.data ?? null
    } catch {
      return null
    }
  },
  { default: () => null }
)

const dateText = computed(() => {
  const raw = article.value?.published_at
  if (!raw) return ''
  const d = new Date(raw)
  if (Number.isNaN(d.getTime())) return ''
  return d.toLocaleDateString('th-TH', { year: 'numeric', month: 'long', day: 'numeric' })
})

useSeoMeta({
  title: () => (article.value ? `${article.value.title} | อีซูซุ เซลส์` : 'ข่าวสาร | อีซูซุ เซลส์'),
  description: () => article.value?.excerpt || ''
})
</script>

<template>
  <div>
    <section class="page-hero" style="--hero-img: url('https://static.wixstatic.com/media/071634_fc0962ea318043acb337e2e9f12c155e~mv2.jpg')">
      <div class="container">
        <div class="breadcrumb">
          <NuxtLink to="/">หน้าแรก</NuxtLink><span>›</span>
          <NuxtLink to="/news">ข่าวสาร</NuxtLink><span>›</span>
          <span>{{ article?.title || '...' }}</span>
        </div>
        <h1 v-if="article">{{ article.title }}</h1>
        <h1 v-else>ข่าวสาร</h1>
      </div>
    </section>

    <section class="section">
      <div class="container article-wrap">
        <div v-if="!article" class="empty-state">
          ไม่พบข่าวสารที่คุณค้นหา –
          <NuxtLink to="/news" style="color: var(--isuzu-red)">ดูข่าวทั้งหมด</NuxtLink>
        </div>

        <article v-else class="article card">
          <img v-if="article.image_url" class="article-img" :src="article.image_url" :alt="article.title">
          <div class="article-body">
            <div class="article-meta">
              <span class="card-tag">ข่าวสาร</span>
              <span v-if="dateText" class="article-date">{{ dateText }}</span>
            </div>
            <h2 class="article-title">{{ article.title }}</h2>
            <p class="article-lead">{{ article.excerpt }}</p>
            <div class="article-content">
              <p v-for="(para, i) in String(article.content || '').split('\n').filter(Boolean)" :key="i">
                {{ para }}
              </p>
            </div>

            <div class="article-foot">
              <NuxtLink to="/news" class="link-more">← กลับไปหน้าข่าวสาร</NuxtLink>
              <NuxtLink to="/contact" class="btn btn-primary btn-sm">ติดต่อเรา</NuxtLink>
            </div>
          </div>
        </article>
      </div>
    </section>
  </div>
</template>

<style scoped>
.article-wrap {
  max-width: 860px;
}

.article-img {
  width: 100%;
  max-height: 460px;
  object-fit: cover;
}

.article-body {
  padding: 30px 34px 34px;
}

.article-meta {
  display: flex;
  align-items: center;
  gap: 14px;
  margin-bottom: 10px;
}

.article-date {
  color: var(--gray);
  font-size: 14px;
}

.article-title {
  font-size: clamp(24px, 3vw, 32px);
  font-weight: 700;
}

.article-lead {
  font-family: 'Kanit', sans-serif;
  color: var(--isuzu-red);
  font-size: 17.5px;
}

.article-content p {
  font-size: 16.5px;
  color: #33373e;
}

.article-foot {
  display: flex;
  align-items: center;
  justify-content: space-between;
  gap: 14px;
  margin-top: 28px;
  padding-top: 20px;
  border-top: 1px solid var(--line);
  flex-wrap: wrap;
}
</style>
