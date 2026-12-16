<script setup lang="ts">
/**
 * ฟอร์มรับข้อมูลลูกค้าทั่วไป (ติดต่อ / นัดหมายบริการ / ขอสินเชื่อ)
 * ส่งไปที่ POST /api/leads → บันทึกลงตาราง leads
 */
const props = withDefaults(
  defineProps<{
    source?: string
    subject?: string
    buttonText?: string
    compact?: boolean
    branchOptions?: string[]
    showServiceFields?: boolean
  }>(),
  {
    source: 'contact',
    subject: '',
    buttonText: 'ส่งข้อมูล',
    compact: false,
    branchOptions: () => [],
    showServiceFields: false
  }
)

const form = reactive({
  name: '',
  phone: '',
  email: '',
  branch: '',
  preferredDate: '',
  subject: props.subject,
  message: '',
  website: '' // honeypot
})

const sending = ref(false)
const result = ref<{ ok: boolean; message: string } | null>(null)

async function submit() {
  result.value = null

  if (form.website) return // honeypot

  sending.value = true
  try {
    const payload: Record<string, any> = {
      name: form.name,
      phone: form.phone,
      email: form.email,
      source: props.source,
      website: form.website,
      subject: props.subject || form.subject
    }

    const lines: string[] = []
    if (props.showServiceFields) {
      if (form.branch) lines.push('สาขา: ' + form.branch)
      if (form.preferredDate) lines.push('วันนัดหมาย: ' + form.preferredDate)
    }
    if (form.message) lines.push(form.message)
    payload.message = lines.join('\n')

    const res: any = await $fetch('/api/leads', { method: 'POST', body: payload })
    result.value = { ok: true, message: res?.data?.message || 'ส่งข้อมูลเรียบร้อยแล้ว ขอบคุณครับ/คะ' }
    form.name = ''
    form.phone = ''
    form.email = ''
    form.message = ''
    form.branch = ''
    form.preferredDate = ''
  } catch (err: any) {
    result.value = {
      ok: false,
      message: err?.data?.message || err?.data?.statusMessage || 'ส่งข้อมูลไม่สำเร็จ กรุณาลองใหม่อีกครั้ง'
    }
  } finally {
    sending.value = false
  }
}
</script>

<template>
  <form class="lead-form form-grid" @submit.prevent="submit">
    <div v-if="result" class="form-alert" :class="result.ok ? 'ok' : 'err'">
      {{ result.message }}
    </div>

    <div class="form-group">
      <label class="form-label">ชื่อ-นามสกุล <span class="req">*</span></label>
      <input
        v-model.trim="form.name"
        class="form-control"
        type="text"
        name="name"
        placeholder="เช่น คุณสมชาย ใจดี"
        required
        autocomplete="name"
      >
    </div>

    <div class="form-group">
      <label class="form-label">เบอร์โทรศัพท์ <span class="req">*</span></label>
      <input
        v-model.trim="form.phone"
        class="form-control"
        type="tel"
        name="phone"
        placeholder="08X-XXX-XXXX"
        required
        autocomplete="tel"
      >
    </div>

    <div class="form-group">
      <label class="form-label">อีเมล</label>
      <input
        v-model.trim="form.email"
        class="form-control"
        type="email"
        name="email"
        placeholder="name@email.com"
        autocomplete="email"
      >
    </div>

    <div v-if="showServiceFields && branchOptions.length" class="form-group">
      <label class="form-label">สาขาที่ต้องการใช้บริการ</label>
      <select v-model="form.branch" class="form-control">
        <option value="">— เลือกสาขา —</option>
        <option v-for="b in branchOptions" :key="b" :value="b">{{ b }}</option>
      </select>
    </div>

    <div v-if="showServiceFields" class="form-group">
      <label class="form-label">วันที่ต้องการนัดหมาย</label>
      <input v-model="form.preferredDate" class="form-control" type="date">
    </div>

    <div v-if="!subject && !showServiceFields" class="form-group full">
      <label class="form-label">หัวข้อ</label>
      <input v-model.trim="form.subject" class="form-control" type="text" placeholder="หัวข้อที่ต้องการติดต่อ">
    </div>

    <div class="form-group full">
      <label class="form-label">รายละเอียด</label>
      <textarea
        v-model="form.message"
        class="form-control"
        name="message"
        placeholder="พิมพ์ข้อความของท่านที่นี่..."
      />
    </div>

    <!-- honeypot -->
    <input v-model="form.website" class="honeypot" type="text" name="website" tabindex="-1" autocomplete="off" aria-hidden="true">

    <div class="form-group full">
      <button class="btn btn-primary" type="submit" :disabled="sending">
        <svg v-if="sending" class="spin" viewBox="0 0 24 24" width="16" height="16" fill="none" stroke="currentColor" stroke-width="2.5"><path d="M12 3a9 9 0 109 9" /></svg>
        {{ sending ? 'กำลังส่งข้อมูล...' : buttonText }}
      </button>
      <p class="form-hint">ข้อมูลของท่านจะถูกใช้เพื่อการติดต่อกลับเท่านั้น</p>
    </div>
  </form>
</template>

<style scoped>
.lead-form {
  position: relative;
}

.spin {
  animation: rot 0.8s linear infinite;
}

@keyframes rot {
  to { transform: rotate(360deg); }
}
</style>
