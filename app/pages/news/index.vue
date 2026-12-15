<script setup lang="ts">
const { data: news } = useApiList('news-all', '/api/news')

useSeoMeta({
  title: 'ข่าวสารและกิจกรรม | อีซูซุ เซลส์',
  description: 'ข่าวสาร งานอีเวนต์ และกิจกรรมต่าง ๆ จากกลุ่มชลบุรีอีซูซุ'
})
</script>

<template>
  <div>
    <section
      class="page-hero"
      style="--hero-img: url('https://static.wixstatic.com/media/071634_9a7124eb27ab4693a5b8538fc96aaab6~mv2.jpg')"
    >
      <div class="container">
        <div class="breadcrumb">
          <NuxtLink to="/">หน้าแรก</NuxtLink><span>›</span><span>ข่าวสาร</span>
        </div>
        <span class="section-kicker">NEWS & ACTIVITIES</span>
        <h1>ข่าวสารและกิจกรรม</h1>
        <p>อัปเดตข่าวสาร กิจกรรม และงานอีเวนต์ล่าสุดจากทางโชว์รูมอีซูซุ</p>
      </div>
    </section>

    <section class="section">
      <div class="container">
        <div class="grid grid-3">
          <NewsCard v-for="n in news" :key="n.slug" :article="n" />
        </div>
        <div v-if="!news.length" class="empty-state">ยังไม่มีข่าวสารในขณะนี้</div>
      </div>
    </section>
  </div>
</template>
