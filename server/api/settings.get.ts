export default defineEventHandler(async () => {
  const { rows } = await queryOrFallback<{ skey: string; svalue: string }[]>(
    'SELECT skey, svalue FROM settings',
    [],
    () => seedData.settings
  )

  const data: Record<string, string> = {}
  for (const r of rows) data[r.skey] = r.svalue

  return { ok: true, data }
})
