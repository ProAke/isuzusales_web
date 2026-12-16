export default defineEventHandler(async (event) => {
  const q = getQuery(event)
  const limit = Number(q.limit || 0)
  const slug = typeof q.slug === 'string' ? q.slug : ''

  const where: string[] = ['is_published = 1']
  const params: unknown[] = []

  if (slug) {
    where.push('slug = ?')
    params.push(slug)
  }

  let sql = `SELECT id, title, slug, excerpt, image_url, published_at
             FROM news WHERE ${where.join(' AND ')}
             ORDER BY published_at DESC, id DESC`
  if (limit > 0) {
    sql += ' LIMIT ?'
    params.push(limit)
  }

  const { rows } = await queryOrFallback<any[]>(sql, params, () =>
    seedData.news.map(({ content: _c, ...rest }: any) => rest)
  )

  if (slug) {
    // ดึง content เต็มเมื่อเป็นหน้ารายละเอียด
    const full = await queryOrFallback<any[]>(
      'SELECT * FROM news WHERE slug = ? AND is_published = 1 LIMIT 1',
      [slug],
      () => seedData.news.filter((n: any) => n.slug === slug)
    )
    return { ok: true, data: full.rows[0] ?? null }
  }

  return { ok: true, data: rows }
})
