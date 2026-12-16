/**
 * Composable ดึงข้อมูล Settings จาก /api/settings (ปลอดภัยแม้ API ล้มเหลว)
 */
export function useSettings() {
  return useAsyncData(
    'site-settings',
    async () => {
      try {
        const res: any = await $fetch('/api/settings')
        return (res?.data ?? res ?? {}) as Record<string, string>
      } catch {
        return {} as Record<string, string>
      }
    },
    { default: () => ({}) as Record<string, string> }
  )
}
