import { useEffect, useState } from 'react'
import { supabase } from '../lib/supabase'
import { useAuth } from '../App'
import { personLabel } from '../lib/names'
import type { StickerHistory } from '../lib/types'

function timeAgo(dateStr: string): string {
  const diff = Date.now() - new Date(dateStr).getTime()
  const mins = Math.floor(diff / 60000)
  if (mins < 1) return 'agora pouco'
  if (mins < 60) return `${mins} min atrás`
  const hours = Math.floor(mins / 60)
  if (hours < 24) return `${hours}h atrás`
  if (Math.floor(hours / 24) === 1) return 'ontem'
  return `${Math.floor(hours / 24)} dias atrás`
}

interface Props {
  open: boolean
  onClose: () => void
}

export default function HistoryDrawer({ open, onClose }: Props) {
  const { auth } = useAuth()
  const [entries, setEntries] = useState<StickerHistory[]>([])
  const [loading, setLoading] = useState(false)
  const [pendingId, setPendingId] = useState<string | null>(null)
  const [confirming, setConfirming] = useState(false)
  const [toast, setToast] = useState<string | null>(null)

  function showToast(msg: string) {
    setToast(msg)
    setTimeout(() => setToast(null), 2500)
  }

  async function confirmDelete() {
    if (!pendingId || !auth) return
    const entry = entries.find((e) => e.id === pendingId)
    if (!entry) return

    setConfirming(true)

    const { data: csData } = await supabase
      .from('collection_stickers')
      .select('quantity_me, quantity_brother')
      .eq('collection_id', auth.collectionId)
      .eq('sticker_id', entry.sticker_code)
      .single()

    const currentMe = csData?.quantity_me ?? 0
    const currentBro = csData?.quantity_brother ?? 0

    const qMe = entry.actor === 'me'
      ? (entry.action === 'added' ? Math.max(0, currentMe - 1) : currentMe + 1)
      : currentMe
    const qBro = entry.actor === 'brother'
      ? (entry.action === 'added' ? Math.max(0, currentBro - 1) : currentBro + 1)
      : currentBro

    const { error: upsertError } = await supabase
      .from('collection_stickers')
      .upsert(
        { collection_id: auth.collectionId, sticker_id: entry.sticker_code, quantity_me: qMe, quantity_brother: qBro },
        { onConflict: 'collection_id,sticker_id' }
      )

    if (upsertError) {
      setConfirming(false)
      setPendingId(null)
      showToast('Erro ao reverter. Tente novamente.')
      return
    }

    const { error: deleteError } = await supabase.from('sticker_history').delete().eq('id', pendingId)
    setConfirming(false)
    setPendingId(null)
    if (deleteError) { showToast('Erro ao remover. Tente novamente.'); return }
    setEntries((prev) => prev.filter((e) => e.id !== pendingId))
    showToast('Ação revertida com sucesso')
  }

  useEffect(() => {
    if (!open || !auth) return
    setLoading(true)
    supabase
      .from('sticker_history')
      .select('*')
      .eq('collection_id', auth.collectionId)
      .order('created_at', { ascending: false })
      .limit(50)
      .then(({ data }) => {
        setEntries((data as StickerHistory[]) || [])
        setLoading(false)
      })
  }, [open, auth])

  function handleClose() {
    setPendingId(null)
    onClose()
  }

  return (
    <>
      <div
        className={`fixed inset-0 z-40 bg-black/40 transition-opacity duration-300 ${
          open ? 'opacity-100 pointer-events-auto' : 'opacity-0 pointer-events-none'
        }`}
        onClick={handleClose}
      />

      <div
        className={`fixed bottom-0 left-1/2 -translate-x-1/2 z-50 w-full max-w-md bg-white dark:bg-[#1e1e1e] rounded-t-3xl transition-transform duration-300 ease-out flex flex-col ${
          open ? 'translate-y-0' : 'translate-y-full'
        }`}
      >
        <div className="w-12 h-1 bg-gray-300 dark:bg-[#333] rounded-full mx-auto mt-3 shrink-0" />

        <div className="flex items-center justify-between px-5 py-3 border-b border-gray-100 dark:border-[#2a2a2a] shrink-0">
          <h2 className="font-bold text-gray-800 dark:text-[#f0f0f0]">Histórico</h2>
          <button onClick={handleClose} className="text-gray-400 dark:text-[#555] p-1 -mr-1">
            <i className="ti ti-x text-lg leading-none" />
          </button>
        </div>

        <div className="overflow-y-auto" style={{ maxHeight: '60vh' }}>
          {loading ? (
            <div className="flex justify-center py-10">
              <div className="w-6 h-6 border-4 border-green-600 border-t-transparent rounded-full animate-spin" />
            </div>
          ) : entries.length === 0 ? (
            <p className="text-center text-gray-400 dark:text-[#555] py-10">Nenhuma alteração ainda</p>
          ) : (
            <ul className="divide-y divide-gray-100 dark:divide-[#2a2a2a] pb-6">
              {entries.map((e) => {
                const person = personLabel(e.actor, auth?.role)
                const actionText = e.action === 'added' ? 'adicionou' : 'removeu'
                const isPending = pendingId === e.id
                return (
                  <li
                    key={e.id}
                    className={`flex items-center gap-3 px-5 py-3 transition-colors ${
                      isPending ? 'bg-red-50 dark:bg-[#2a0a0a]' : ''
                    }`}
                  >
                    <div
                      className={`w-9 h-9 rounded-full flex items-center justify-center text-white text-xs font-bold ${
                        e.actor === 'me' ? 'bg-orange-400' : 'bg-blue-400'
                      }`}
                    >
                      {person.short}
                    </div>
                    <div className="flex-1 min-w-0">
                      <p className="text-sm text-gray-800 dark:text-[#f0f0f0] leading-snug">
                        <span className="font-semibold">{person.name}</span>{' '}
                        {actionText}{' '}
                        <span className="font-mono font-semibold">{e.sticker_code}</span>
                        {' · '}
                        <span className="text-gray-500 dark:text-[#aaa]">{e.sticker_name}</span>
                      </p>
                      <p className="text-xs text-gray-400 dark:text-[#555] mt-0.5">{timeAgo(e.created_at)}</p>
                    </div>
                    <button
                      onClick={() => setPendingId(isPending ? null : e.id)}
                      className={`shrink-0 transition-colors p-1 -mr-1 ${
                        isPending
                          ? 'text-red-400'
                          : 'text-gray-300 dark:text-[#444] hover:text-red-400 dark:hover:text-red-400'
                      }`}
                    >
                      <i className="ti ti-x text-base leading-none block" />
                    </button>
                  </li>
                )
              })}
            </ul>
          )}
        </div>

        {pendingId && (
          <div className="shrink-0 border-t border-gray-100 dark:border-[#2a2a2a] px-5 py-4 flex items-center justify-between gap-3 bg-white dark:bg-[#1e1e1e]">
            <p className="text-sm text-gray-700 dark:text-[#ccc] font-medium">Deseja reverter essa ação?</p>
            <div className="flex gap-2">
              <button
                onClick={() => setPendingId(null)}
                className="px-4 py-1.5 rounded-full text-sm font-medium bg-gray-100 dark:bg-[#2a2a2a] text-gray-600 dark:text-[#aaa] hover:bg-gray-200 dark:hover:bg-[#333]"
              >
                Não
              </button>
              <button
                onClick={confirmDelete}
                disabled={confirming}
                className="px-4 py-1.5 rounded-full text-sm font-medium bg-red-500 text-white hover:bg-red-600 disabled:opacity-60 flex items-center gap-1.5"
              >
                {confirming && <div className="w-3 h-3 border-2 border-white border-t-transparent rounded-full animate-spin" />}
                Sim
              </button>
            </div>
          </div>
        )}
      </div>

      {toast && (
        <div className="fixed bottom-6 left-1/2 -translate-x-1/2 z-60 bg-gray-900 text-white text-sm px-4 py-2 rounded-full shadow-lg whitespace-nowrap">
          {toast}
        </div>
      )}
    </>
  )
}
