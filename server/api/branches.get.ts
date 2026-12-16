export default defineEventHandler(async () => {
  const { rows } = await queryOrFallback<any[]>(
    'SELECT * FROM branches WHERE is_active = 1 ORDER BY sort_order ASC, id ASC',
    [],
    () => seedData.branches
  )

  return { ok: true, data: rows }
})
