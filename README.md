# app-educativo

Uma skill de agente que faz o app **ensinar o próprio domínio** — tooltips que explicam o porquê, tours puláveis, painéis "sobre este conceito", glossário com fontes, checkpoints leves — sem virar tutorial genérico e sem inventar conceito.

O princípio: o aluno é quem usa o app, e tudo que ele aprende precisa ser rastreável a uma fonte registrada (vídeo, artigo, documentação) ou ao código.

## O que resolve

Apps que escondem conhecimento atrás de números e siglas viram caixa-preta. Esta skill define:

- **classificação** do app (`sim` / `parcial` / `nao`) num campo único;
- **Plano Educativo** obrigatório antes de qualquer UI: aluno-alvo, tabela `conceito → fonte → elemento → prioridade`, roadmap incremental;
- **catálogo de 11 elementos** com critério de uso e antipadrões;
- **pipeline de fontes**: transcrição → conceitos → elementos, com regra explícita de "nunca inventar".

## Instalação

```bash
git clone https://github.com/orafacruz/app-educativo
cd app-educativo
./install.sh
```

O `install.sh` cria (ou atualiza) o symlink `~/.agents/skills/app-educativo` → este repositório. Ele é idempotente, recusa sobrescrever diretório real e verifica o `readlink` antes de sair.

Requisitos: `bash` e um agente que leia `~/.agents/skills/` (OpenCode, Claude Code com loader equivalente).

## Uso

A skill dispara em três situações:

| Gatilho | Quando |
|---|---|
| A | App novo ou melhoria: classificar antes de fechar o plano |
| B | Antes de implementar UI: exigir o Plano Educativo no `DESIGN.md` |
| C | "me ensine X sobre este app": resposta estruturada com fonte |

Exemplo mínimo de classificação no `README.md` do seu app:

```
educativo: parcial
```

Classificação, tabela e catálogo estão em [`SKILL.md`](SKILL.md).

## Estrutura

```
SKILL.md              # a skill (fonte da verdade)
install.sh            # symlink idempotente + verificação
overlay.example.md    # template do seu conteúdo privado (local/)
.gitignore            # local/, transcrições brutas, chaves
docs/                 # plano, elementos, curadoria (Fases 2 e 3)
examples/             # planos educativos fictícios (Fase 2)
```

## Roadmap

- **Fase 1 — MVP:** skill genérica, README, MIT, instalador, changelog. ✅
- **Fase 2 — conteúdo pedagógico:** `docs/elementos.md` (quando usar, antiexemplo, custo), `docs/plano-educativo.md` preenchível, dois planos de exemplo, checklist de revisão.
- **Fase 3 — curadoria de fontes:** `docs/fontes.md` com o pipeline, biblioteca de verbetes (definição + analogia + fonte) e regra de atribuição.

Snippets de implementação (React/HTML) e scripts auxiliares ficam fora do escopo por enquanto.

## English summary

An agent skill that makes an app teach its own domain from the inside: contextual tooltips, skippable tours, "about this concept" panels, glossary with source attribution, lightweight checkpoints. It enforces a single `educativo:` classification, a mandatory teaching plan (concept → source → UI element → priority) before any UI work, a catalog of 11 approved patterns with anti-patterns, and a transcript-to-concept pipeline that never invents material. Visible product text follows the product's language.

## Licença

MIT — veja [LICENSE](LICENSE). Transcrições de terceiros não são versionadas neste repositório; apenas conceito derivado com link para a fonte.
