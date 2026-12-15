export default defineEventHandler(async (event) => {
  const q = getQuery(event)
  const category = typeof q.category === 'string' ? q.category : ''
  const featured = typeof q.featured === 'string' ? q.featured : ''
  const slug = typeof q.slug === 'string' ? q.slug : ''
  const limit = Number(q.limit || 0)

  const where: string[] = ['status = 1']
  const params: unknown[] = []

  if (category) {
    where.push('category = ?')
    params.push(category)
  }
  if (featured === '1') where.push('is_featured = 1')
  if (slug) {
    where.push('slug = ?')
    params.push(slug)
  }

  let sql = `SELECT * FROM vehicles WHERE ${where.join(' AND ')} ORDER BY sort_order ASC, id ASC`
  if (limit > 0) {
    sql += ' LIMIT ?'
    params.push(limit)
  }

  const { rows } = await queryOrFallback<any[]>(sql, params, () => seedData.vehicles)

  return { ok: true, data: rows }
})
