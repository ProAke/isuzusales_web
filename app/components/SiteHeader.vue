<script setup lang="ts">
const route = useRoute()
const mobileOpen = ref(false)
const servicesOpen = ref(false)
const scrolled = ref(false)

const nav = [
  { label: 'หน้าแรก', to: '/' },
  { label: 'เกี่ยวกับเรา', to: '/about' },
  { label: 'รถปิกอัพ', to: '/pickup' },
  { label: 'รถอเนกประสงค์', to: '/mu-x' },
  {
    label: 'รถบรรทุก',
    to: '/truck',
    children: [
      { label: 'รถบรรทุกอีซูซุ', to: '/truck' },
      { label: 'รถแทรกเตอร์ / GIGA', to: '/tractor' }
    ]
  },
  { label: 'โปรโมชั่น', to: '/promotion' },
  { label: 'ข่าวสาร', to: '/news' },
  { label: 'บริการ', to: '/services' },
  { label: 'ติดต่อเรา', to: '/contact' }
]

function isActive(to: string) {
  if (to === '/') return route.path === '/'
  return route.path === to || route.path.startsWith(to + '/')
}

function closeAll() {
  mobileOpen.value = false
  servicesOpen.value = false
}

onMounted(() => {
  const onScroll = () => (scrolled.value = window.scrollY > 10)
  onScroll()
  window.addEventListener('scroll', onScroll, { passive: true })
})

watch(() => route.fullPath, closeAll)
</script>

<template>
  <header class="site-header" :class="{ scrolled }">
    <div class="topbar">
      <div class="container topbar-inner">
        <div class="topbar-left">
          <a href="tel:038386917">
            <svg viewBox="0 0 24 24" width="14" height="14" fill="currentColor"><path d="M6.6 10.8c1.4 2.8 3.8 5.1 6.6 6.6l2.2-2.2c.3-.3.7-.4 1-.2 1.1.4 2.4.6 3.6.6.6 0 1 .4 1 1V20c0 .6-.4 1-1 1C10.6 21 3 13.4 3 4c0-.6.4-1 1-1h3.5c.6 0 1 .4 1 1 0 1.3.2 2.5.6 3.6.1.4 0 .7-.2 1L6.6 10.8z"/></svg>
            โชว์รูม 038-386-691-710
          </a>
          <a href="tel:0892453861">
            <svg viewBox="0 0 24 24" width="14" height="14" fill="currentColor"><path d="M6.6 10.8c1.4 2.8 3.8 5.1 6.6 6.6l2.2-2.2c.3-.3.7-.4 1-.2 1.1.4 2.4.6 3.6.6.6 0 1 .4 1 1V20c0 .6-.4 1-1 1C10.6 21 3 13.4 3 4c0-.6.4-1 1-1h3.5c.6 0 1 .4 1 1 0 1.3.2 2.5.6 3.6.1.4 0 .7-.2 1L6.6 10.8z"/></svg>
            ศูนย์บริการ 089-245-3861
          </a>
        </div>
        <div class="topbar-right">
          <NuxtLink to="/finance">คำนวณค่างวด</NuxtLink>
          <span class="dot">•</span>
          <span>จันทร์ – เสาร์ 08:30 – 17:00 น.</span>
        </div>
      </div>
    </div>

    <div class="navbar">
      <div class="container navbar-inner">
        <NuxtLink to="/" class="logo" aria-label="หน้าแรก อีซูซุ เซลส์">
          <span class="logo-mark">ISUZU</span>
          <span class="logo-sub">SALES<span class="logo-th">กลุ่มชลบุรีอีซูซุ</span></span>
        </NuxtLink>

        <nav class="nav-desktop" aria-label="เมนูหลัก">
          <ul>
            <li v-for="item in nav" :key="item.to" class="nav-item" :class="{ 'has-drop': item.children }">
              <NuxtLink :to="item.to" :class="{ active: isActive(item.to) }">
                {{ item.label }}
                <svg v-if="item.children" class="caret" viewBox="0 0 24 24" width="12" height="12" fill="currentColor"><path d="M7 10l5 5 5-5z"/></svg>
              </NuxtLink>
              <ul v-if="item.children" class="dropdown">
                <li v-for="c in item.children" :key="c.to">
                  <NuxtLink :to="c.to">{{ c.label }}</NuxtLink>
                </li>
              </ul>
            </li>
          </ul>
        </nav>

        <a href="tel:038386917" class="btn btn-primary btn-sm nav-cta">โทรหาเรา</a>

        <button
          class="burger"
          :class="{ open: mobileOpen }"
          aria-label="เปิดเมนู"
          @click="mobileOpen = !mobileOpen"
        >
          <span /><span /><span />
        </button>
      </div>
    </div>

    <transition name="slide">
      <nav v-if="mobileOpen" class="nav-mobile" aria-label="เมนูมือถือ">
        <ul>
          <li v-for="item in nav" :key="item.to">
            <NuxtLink :to="item.to" :class="{ active: isActive(item.to) }">{{ item.label }}</NuxtLink>
            <ul v-if="item.children" class="sub">
              <li v-for="c in item.children" :key="c.to">
                <NuxtLink :to="c.to">{{ c.label }}</NuxtLink>
              </li>
            </ul>
          </li>
          <li><NuxtLink to="/finance">คำนวณค่างวด</NuxtLink></li>
        </ul>
        <a href="tel:038386917" class="btn btn-primary" style="width: 100%; margin-top: 14px">
          โทร 038-386-691-710
        </a>
      </nav>
    </transition>
  </header>
</template>

<style scoped>
.site-header {
  position: fixed;
  top: 0;
  left: 0;
  right: 0;
  z-index: 100;
  transition: box-shadow 0.25s ease;
}

.site-header.scrolled {
  box-shadow: 0 8px 24px rgba(0, 0, 0, 0.14);
}

.topbar {
  background: var(--ink);
  color: #c9cdd6;
  font-size: 13.5px;
}

.topbar-inner {
  display: flex;
  justify-content: space-between;
  align-items: center;
  min-height: 36px;
  gap: 14px;
}

.topbar-left,
.topbar-right {
  display: flex;
  align-items: center;
  gap: 18px;
  flex-wrap: wrap;
}

.topbar a {
  display: inline-flex;
  align-items: center;
  gap: 6px;
  transition: color 0.2s;
}

.topbar a:hover {
  color: #fff;
}

.topbar .dot {
  opacity: 0.4;
}

.navbar {
  background: rgba(255, 255, 255, 0.97);
  backdrop-filter: blur(8px);
  border-bottom: 1px solid rgba(0, 0, 0, 0.06);
}

.navbar-inner {
  display: flex;
  align-items: center;
  gap: 20px;
  min-height: 72px;
}

.logo {
  display: flex;
  flex-direction: column;
  line-height: 1;
  margin-right: auto;
}

.logo-mark {
  font-family: 'Kanit', sans-serif;
  font-weight: 700;
  font-size: 30px;
  letter-spacing: 0.04em;
  color: var(--isuzu-red);
  transform: skewX(-8deg);
}

.logo-sub {
  font-family: 'Kanit', sans-serif;
  font-size: 11px;
  letter-spacing: 0.32em;
  color: var(--ink);
  font-weight: 600;
  display: flex;
  gap: 8px;
  align-items: center;
  margin-top: 3px;
}

.logo-th {
  letter-spacing: 0.02em;
  color: var(--gray);
  font-weight: 400;
}

.nav-desktop ul {
  display: flex;
  list-style: none;
  margin: 0;
  padding: 0;
  gap: 2px;
}

.nav-item {
  position: relative;
}

.nav-item > a {
  display: inline-flex;
  align-items: center;
  gap: 4px;
  padding: 10px 11px;
  font-family: 'Kanit', sans-serif;
  font-size: 15.5px;
  font-weight: 500;
  color: var(--ink);
  border-radius: 8px;
  transition: color 0.2s, background 0.2s;
}

.nav-item > a:hover,
.nav-item > a.active {
  color: var(--isuzu-red);
}

.nav-item > a.active {
  background: var(--isuzu-red-soft);
}

.caret {
  opacity: 0.6;
}

.dropdown {
  position: absolute;
  top: 100%;
  left: 0;
  min-width: 220px;
  background: #fff;
  border-radius: 12px;
  box-shadow: 0 18px 40px rgba(0, 0, 0, 0.14);
  padding: 8px;
  display: block !important;
  opacity: 0;
  visibility: hidden;
  transform: translateY(8px);
  transition: all 0.2s ease;
}

.nav-item:hover .dropdown,
.nav-item:focus-within .dropdown {
  opacity: 1;
  visibility: visible;
  transform: translateY(0);
}

.dropdown li a {
  display: block;
  padding: 9px 12px;
  border-radius: 8px;
  font-size: 14.5px;
  font-family: 'Kanit', sans-serif;
}

.dropdown li a:hover {
  background: var(--isuzu-red-soft);
  color: var(--isuzu-red);
}

.nav-cta {
  flex-shrink: 0;
}

.burger {
  display: none;
  flex-direction: column;
  gap: 5px;
  background: none;
  border: 0;
  padding: 8px;
  cursor: pointer;
}

.burger span {
  width: 24px;
  height: 2.5px;
  background: var(--ink);
  border-radius: 2px;
  transition: all 0.25s ease;
}

.burger.open span:nth-child(1) { transform: translateY(7.5px) rotate(45deg); }
.burger.open span:nth-child(2) { opacity: 0; }
.burger.open span:nth-child(3) { transform: translateY(-7.5px) rotate(-45deg); }

.nav-mobile {
  background: #fff;
  border-top: 1px solid var(--line);
  padding: 14px 20px 22px;
  box-shadow: 0 20px 30px rgba(0, 0, 0, 0.12);
  max-height: calc(100vh - var(--header-h) - 36px);
  overflow-y: auto;
}

.nav-mobile ul {
  list-style: none;
  margin: 0;
  padding: 0;
}

.nav-mobile > ul > li > a {
  display: block;
  padding: 12px 6px;
  font-family: 'Kanit', sans-serif;
  font-size: 16.5px;
  font-weight: 500;
  border-bottom: 1px solid var(--line);
}

.nav-mobile a.active {
  color: var(--isuzu-red);
}

.nav-mobile .sub {
  padding: 4px 0 8px 16px;
}

.nav-mobile .sub a {
  display: block;
  padding: 8px 6px;
  color: var(--gray);
  font-size: 15px;
}

.slide-enter-active,
.slide-leave-active {
  transition: all 0.25s ease;
}

.slide-enter-from,
.slide-leave-to {
  opacity: 0;
  transform: translateY(-10px);
}

@media (max-width: 1100px) {
  .nav-desktop,
  .nav-cta {
    display: none;
  }
  .burger {
    display: flex;
  }
}

@media (max-width: 768px) {
  .topbar-right {
    display: none;
  }
  .topbar-left a:nth-child(2) {
    display: none;
  }
  .topbar-inner {
    justify-content: center;
  }
  .logo-mark {
    font-size: 26px;
  }
  .logo-th {
    display: none;
  }
}
</style>
