/**
 * Helper ดึงข้อมูล list จาก API แบบปลอดภัย (fallback เป็น [] ถ้าล้มเหลว)
 */
export function useApiList<T = any>(key: string, url: string) {
  return useAsyncData<T[]>(
    key,
    async () => {
      try {
        const res: any = await $fetch(url)
        return (res?.data ?? res ?? []) as T[]
      } catch (err) {
        console.error('[useApiList]', url, err)
        return [] as T[]
      }
    },
    { default: () => [] as T[] }
  )
}
