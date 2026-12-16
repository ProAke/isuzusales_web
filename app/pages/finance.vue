<script setup lang="ts">
/**
 * เครื่องคำนวณค่างวด (ผ่อนแบบอัตราดอกเบี้ยคงที่ / flat rate)
 * ผลลัพธ์เป็นการประมาณการเบื้องต้นเท่านั้น
 */
const price = ref(800000)
const downPercent = ref(15)
const months = ref(60)
const ratePerYear = ref(3.5)

const downAmount = computed(() => Math.round((price.value * downPercent.value) / 100))
const principal = computed(() => Math.max(price.value - downAmount.value, 0))

const totalInterest = computed(() =>
  Math.round(principal.value * (ratePerYear.value / 100) * (months.value / 12))
)

const totalPayable = computed(() => principal.value + totalInterest.value)

const monthly = computed(() =>
  months.value > 0 ? Math.round(totalPayable.value / months.value) : 0
)

const fmt = (n: number) => n.toLocaleString('th-TH')

const rateOptions = [1.49, 0.99, 2.5, 3.5, 5, 6.5]
const monthOptions = [12, 24, 36, 48, 60, 72, 84]

useSeoMeta({
  title: 'คำนวณค่างวด | อีซูซุ เซลส์',
  description: 'คำนวณค่างวดและยอดผ่อนรถยนต์อีซูซุเบื้องต้นฟรี พร้อมขอสินเชื่อจากทางโชว์รูม'
})
</script>

<template>
  <div>
    <section
      class="page-hero"
      style="--hero-img: url('https://static.wixstatic.com/media/071634_4e38f87e0173482da131665eec66357f~mv2.jpg')"
    >
      <div class="container">
        <div class="breadcrumb">
          <NuxtLink to="/">หน้าแรก</NuxtLink><span>›</span><span>คำนวณค่างวด</span>
        </div>
        <span class="section-kicker">FINANCIAL</span>
        <h1>คำนวณค่างวด</h1>
        <p>ประเมินค่างวดและยอดผ่อนเบื้องต้นด้วยตัวเองฟรี ก่อนขออนุมัติสินเชื่อจริง</p>
      </div>
    </section>

    <section class="section">
      <div class="container calc-layout">
        <div class="calc-card card">
          <div class="card-body">
            <h2 class="calc-title">กรอกข้อมูลรถ</h2>

            <div class="calc-field">
              <label>ราคารถ (บาท)</label>
              <input v-model.number="price" class="form-control" type="number" min="0" step="10000">
            </div>

            <div class="calc-field">
              <label>เงินดาวน์ ({{ downPercent }}% ≈ {{ fmt(downAmount) }} บาท)</label>
              <input v-model.number="downPercent" class="range" type="range" min="0" max="50" step="1">
            </div>

            <div class="calc-field">
              <label>ระยะเวลาผ่อน</label>
              <div class="chip-row">
                <button
                  v-for="m in monthOptions"
                  :key="m"
                  type="button"
                  class="chip"
                  :class="{ on: months === m }"
                  @click="months = m"
                >
                  {{ m }} เดือน
                </button>
              </div>
            </div>

            <div class="calc-field">
              <label>อัตราดอกเบี้ย (% ต่อปี)</label>
              <div class="chip-row">
                <button
                  v-for="r in rateOptions"
                  :key="r"
                  type="button"
                  class="chip"
                  :class="{ on: ratePerYear === r }"
                  @click="ratePerYear = r"
                >
                  {{ r }}%
                </button>
              </div>
            </div>
          </div>
        </div>

        <div class="calc-result">
          <div class="result-main">
            <span>ค่างวดโดยประมาณ / เดือน</span>
            <strong>{{ fmt(monthly) }} <i>บาท</i></strong>
            <p>ผ่อน {{ months }} เดือน • ดอกเบี้ย {{ ratePerYear }}% ต่อปี (คงที่)</p>
          </div>

          <ul class="result-list">
            <li><span>ราคาสุทธิ</span><strong>{{ fmt(price) }} บาท</strong></li>
            <li><span>เงินดาวน์</span><strong>{{ fmt(downAmount) }} บาท</strong></li>
            <li><span>ยอดจัด</span><strong>{{ fmt(principal) }} บาท</strong></li>
            <li><span>ดอกเบี้ยรวม</span><strong>{{ fmt(totalInterest) }} บาท</strong></li>
            <li class="total"><span>ยอดผ่อนรวม</span><strong>{{ fmt(totalPayable) }} บาท</strong></li>
          </ul>

          <p class="disclaimer">
            * ตัวเลขเป็นการประมาณการเบื้องต้นเท่านั้น อัตราดอกเบี้ยและค่างวดจริงอาจเปลี่ยนแปลงตามเงื่อนไขสินเชื่อของแต่ละสถาบันการเงิน
          </p>

          <div class="result-cta">
            <NuxtLink to="/contact" class="btn btn-primary">ขอสินเชื่อ / อนุมัติเบื้องต้น</NuxtLink>
            <a href="tel:038386917" class="btn btn-outline">โทรปรึกษาที่ปรึกษาการขาย</a>
          </div>
        </div>
      </div>
    </section>
  </div>
</template>

<style scoped>
.calc-layout {
  display: grid;
  grid-template-columns: 1fr 1fr;
  gap: 32px;
  align-items: start;
}

.calc-title {
  font-size: 22px;
  margin-bottom: 20px;
}

.calc-field {
  margin-bottom: 22px;
}

.calc-field label {
  display: block;
  font-family: 'Kanit', sans-serif;
  font-weight: 500;
  margin-bottom: 8px;
  font-size: 15.5px;
}

.range {
  width: 100%;
  accent-color: var(--isuzu-red);
}

.chip-row {
  display: flex;
  gap: 8px;
  flex-wrap: wrap;
}

.chip {
  border: 1.5px solid var(--line);
  background: #fff;
  border-radius: 999px;
  padding: 7px 16px;
  font-size: 14.5px;
  cursor: pointer;
  transition: all 0.18s ease;
  font-family: 'Kanit', sans-serif;
}

.chip:hover {
  border-color: var(--isuzu-red);
  color: var(--isuzu-red);
}

.chip.on {
  background: var(--isuzu-red);
  border-color: var(--isuzu-red);
  color: #fff;
  font-weight: 600;
}

.calc-result {
  position: sticky;
  top: 130px;
}

.result-main {
  background: linear-gradient(130deg, #17191e, #2d323b);
  color: #fff;
  border-radius: var(--radius);
  padding: 30px 32px;
  text-align: center;
}

.result-main span {
  color: var(--gray-2);
  font-size: 15px;
}

.result-main strong {
  display: block;
  font-family: 'Kanit', sans-serif;
  font-size: clamp(38px, 5vw, 52px);
  color: #ff5a68;
  line-height: 1.15;
  margin: 6px 0;
}

.result-main strong i {
  font-style: normal;
  font-size: 20px;
  color: #fff;
}

.result-main p {
  margin: 0;
  color: var(--gray-2);
  font-size: 14px;
}

.result-list {
  list-style: none;
  padding: 18px 22px;
  margin: 16px 0 0;
  background: #fff;
  border-radius: var(--radius);
  box-shadow: var(--shadow);
}

.result-list li {
  display: flex;
  justify-content: space-between;
  padding: 9px 0;
  border-bottom: 1px dashed var(--line);
  font-size: 15.5px;
}

.result-list li:last-child {
  border-bottom: 0;
}

.result-list .total strong {
  color: var(--isuzu-red);
  font-size: 18px;
}

.disclaimer {
  font-size: 13px;
  color: var(--gray);
  margin: 14px 4px;
}

.result-cta {
  display: flex;
  gap: 12px;
  flex-wrap: wrap;
}

@media (max-width: 900px) {
  .calc-layout {
    grid-template-columns: 1fr;
  }
  .calc-result {
    position: static;
  }
}
</style>
