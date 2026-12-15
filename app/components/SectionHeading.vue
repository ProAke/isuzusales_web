<script setup lang="ts">
defineProps<{
  kicker?: string
  title: string
  sub?: string
}>()
</script>

<template>
  <div class="section-head">
    <div>
      <span v-if="kicker" class="section-kicker">{{ kicker }}</span>
      <h2 class="section-title">{{ title }}</h2>
      <p v-if="sub" class="section-sub">{{ sub }}</p>
    </div>
    <div class="section-actions">
      <slot name="action" />
    </div>
  </div>
</template>

<style scoped>
.section-actions {
  padding-bottom: 6px;
}
</style>
