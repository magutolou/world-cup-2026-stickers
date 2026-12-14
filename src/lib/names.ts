import type { UserRole } from './auth'

// 'me' é a coluna de quem criou a coleção, 'brother' é a da outra pessoa.
// Quem está olhando sempre aparece como "Você".
export function personLabel(actor: 'me' | 'brother', role: UserRole | undefined) {
  const isViewer = (actor === 'me') === (role !== 'partner')
  return isViewer ? { name: 'Você', short: 'VC' } : { name: 'Parceiro', short: 'PAR' }
}
