# Álbum Copa 2026

App de celular para duas pessoas completarem juntas o mesmo álbum de figurinhas da Copa do Mundo 2026, mesmo morando em cidades diferentes.

Fiz para usar com meu irmão. Usamos durante a Copa inteira e completamos o álbum em julho de 2026. O projeto está encerrado, mas continua no ar para quem quiser testar.

**Testar:** [stickers-theta.vercel.app](https://stickers-theta.vercel.app). Toque em "Criar nova coleção" e entre no álbum. É uma demonstração, então não guarde nela nada que você não possa perder.

## O que ele faz

- **Álbum** com as 980 figurinhas, organizado por grupo e seleção, com o progresso de cada uma.
- **Busca** por país ou código, sem precisar acertar acento ou hífen.
- **Listas** de figurinhas que faltam e de repetidas.
- **Sincronização em tempo real**: o que um marca aparece no aparelho do outro, sem recarregar.
- **Histórico** de quem adicionou ou removeu cada figurinha.
- **Leitura pela câmera** (experimental): reconhece o código no verso da figurinha e adiciona várias de uma vez, com confirmação antes de salvar.
- **Modo escuro** e navegação deslizando entre as abas.

## Como funciona

**Acesso sem cadastro.** Ao criar uma coleção, o app gera dois links, um para cada pessoa, cada um com um token próprio. Abrir o link basta para entrar, e o acesso fica salvo no aparelho.

**Um álbum só, duas quantidades.** Cada figurinha guarda quantas cada pessoa tem. Como o álbum físico é um só, a primeira cópia vai para o álbum e o resto conta como repetida. Essa regra está em um único lugar, [`src/lib/extras.ts`](src/lib/extras.ts).

**Tempo real.** A tela inicial, o álbum e as listas assinam as mudanças da tabela `collection_stickers` pelo Supabase Realtime.

## Tecnologias

| Camada | Ferramenta |
|---|---|
| Interface | React 19, TypeScript, Tailwind CSS 4 |
| Build e PWA | Vite 8, vite-plugin-pwa |
| Banco e tempo real | Supabase (PostgreSQL) |
| Leitura do código | Tesseract.js (OCR no próprio navegador) |

Construído com a ajuda do Claude Code.

## Rodar localmente

Você precisa do Node.js e de um projeto no [Supabase](https://supabase.com).

1. No editor SQL do Supabase, rode os arquivos de [`supabase/migrations`](supabase/migrations) na ordem numérica.
2. Copie `.env.example` para `.env.local` e preencha a URL e a chave `anon` do seu projeto.
3. Instale e suba o servidor:

```bash
npm install
npm run dev
```

## Estrutura

```
src/
  pages/        telas: início, álbum, seleção, listas, câmera, configurações
  components/   cartão e janela da figurinha, histórico, navegação
  lib/          Supabase, acesso por token, regra de repetidas, histórico
supabase/
  migrations/   tabelas, catálogo das figurinhas e histórico
```

## Limitações

- Foi feito para duas pessoas de confiança. As políticas do banco não isolam uma coleção da outra, então quem tiver a chave pública do projeto consegue ler e alterar os dados. Para abrir a mais gente, o primeiro passo seria autenticação e regras de acesso por coleção.
- Os nomes dos dois usuários estão fixos no código.
- A leitura pela câmera depende muito da luz e ainda mostra um painel de depuração.
