<script setup lang="ts">
const { data: products } = useApiList('products-all', '/api/products')

useSeoMeta({
  title: 'ช้อปออนไลน์ | อีซูซุ เซลส์',
  description: 'ช้อปสินค้า อะไหล่แท้ และของแต่งอีซูซุออนไลน์จากกลุ่มชลบุรีอีซูซุ'
})
</script>

<template>
  <div>
    <section
      class="page-hero"
      style="--hero-img: url('https://static.wixstatic.com/media/4db7e2_cab2793074064f2b946b2eeca47147b9~mv2.jpg')"
    >
      <div class="container">
        <div class="breadcrumb">
          <NuxtLink to="/">หน้าแรก</NuxtLink><span>›</span><span>ช้อปออนไลน์</span>
        </div>
        <span class="section-kicker">ONLINE SHOP</span>
        <h1>ช้อปออนไลน์</h1>
        <p>สินค้า อะไหล่แท้ และของแต่งอีซูซุ – สั่งซื้อหรือสอบถามผ่าน LINE ได้ทันที</p>
      </div>
    </section>

    <section class="section">
      <div class="container">
        <div class="grid grid-3">
          <article v-for="p in products" :key="p.slug" class="card product-card">
            <div class="card-media" style="aspect-ratio: 1 / 1">
              <img v-if="p.image_url" :src="p.image_url" :alt="p.name" loading="lazy">
              <div v-else class="placeholder-img">{{ p.name }}</div>
            </div>
            <div class="card-body">
              <h3 class="card-title">{{ p.name }}</h3>
              <p class="card-text">{{ p.description }}</p>
              <div class="product-foot">
                <span class="badge-price">{{ p.price || 'สอบถามราคา' }}</span>
                <a href="https://line.me/R/ti/p/@qpn6186n" target="_blank" rel="noopener" class="link-more">
                  สั่งทาง LINE <span>→</span>
                </a>
              </div>
            </div>
          </article>
        </div>
        <div v-if="!products.length" class="empty-state">ยังไม่มีสินค้าในขณะนี้</div>
      </div>
    </section>
  </div>
</template>

<style scoped>
.product-foot {
  display: flex;
  align-items: center;
  justify-content: space-between;
  margin-top: 14px;
  gap: 10px;
}
</style>
