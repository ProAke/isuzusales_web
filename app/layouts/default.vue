<script setup lang="ts">
const { data: settings } = useSettings()
</script>

<template>
  <div class="layout">
    <SiteHeader />
    <main class="main">
      <slot />
    </main>
    <SiteFooter />
    <a
      class="float-line"
      href="https://line.me/R/ti/p/@qpn6186n"
      target="_blank"
      rel="noopener"
      aria-label="LINE"
    >
      <svg viewBox="0 0 24 24" width="26" height="26" fill="currentColor" aria-hidden="true">
        <path
          d="M12 3C6.48 3 2 6.58 2 11c0 3.95 3.5 7.25 8.25 7.9.32.07.76.21.87.49.1.25.07.65.03.9l-.14.86c-.04.25-.2.98.86.53s5.73-3.37 7.82-5.78C21.36 14.5 22 12.85 22 11c0-4.42-4.48-8-10-8zm-3.4 10.2H6.2c-.3 0-.55-.24-.55-.54V9.3c0-.3.25-.54.55-.54s.55.24.55.54v2.82h1.85c.3 0 .55.24.55.54s-.25.54-.55.54zm1.24-.54c0 .3-.25.54-.55.54s-.55-.24-.55-.54V9.3c0-.3.25-.54.55-.54s.55.24.55.54v3.36zm4.66.54h-2.3c-.3 0-.55-.24-.55-.54V9.3c0-.3.25-.54.55-.54h2.3c.3 0 .55.24.55.54s-.25.54-.55.54H13.7v.72h1.4c.3 0 .55.24.55.54s-.25.54-.55.54H13.7v.74h1.65c.3 0 .55.24.55.54s-.25.54-.55.54zm4.2-2.17c.3 0 .55.24.55.54s-.25.54-.55.54h-1.3v1.09h1.3c.3 0 .55.24.55.54s-.25.54-.55.54h-1.85c-.3 0-.55-.24-.55-.54V9.3c0-.3.25-.54.55-.54h1.85c.3 0 .55.24.55.54s-.25.54-.55.54H19.2v1.07h1.3z"
        />
      </svg>
    </a>
  </div>
</template>

<style scoped>
.layout {
  display: flex;
  flex-direction: column;
  min-height: 100vh;
}

.main {
  flex: 1;
  padding-top: var(--header-h);
}

.float-line {
  position: fixed;
  right: 20px;
  bottom: 22px;
  z-index: 60;
  width: 56px;
  height: 56px;
  border-radius: 50%;
  background: #06c755;
  color: #fff;
  display: flex;
  align-items: center;
  justify-content: center;
  box-shadow: 0 10px 26px rgba(6, 199, 85, 0.42);
  transition: transform 0.2s ease;
}

.float-line:hover {
  transform: scale(1.08);
}

@media (max-width: 640px) {
  .float-line {
    right: 14px;
    bottom: 14px;
    width: 50px;
    height: 50px;
  }
}
</style>
