export default defineEventHandler(async (event) => {
  const q = getQuery(event)
  const limit = Number(q.limit || 0)

  let sql = 'SELECT * FROM promotions WHERE is_active = 1 ORDER BY sort_order ASC, id ASC'
  const params: unknown[] = []
  if (limit > 0) {
    sql += ' LIMIT ?'
    params.push(limit)
  }

  const { rows } = await queryOrFallback<any[]>(sql, params, () => seedData.promotions)

  return { ok: true, data: rows }
})
