---
name: app-educativo
description: Ensina dentro da própria aplicação com tooltips, tours, painéis conceituais, glossário e atribuição de fontes. Use ao planejar ou criar um app novo (classificar educativo como sim, parcial ou não), ao incluir melhoria em app já classificado como educativo, ou quando o usuário pedir para ser ensinado sobre algo na aplicação.
---

# App Educativo — ensinar dentro da aplicação

## Ideia central

Um app educativo usa a própria interface para ensinar o domínio que gerencia. O aluno é quem usa o app, que deve terminar sabendo explicar ou decidir algo que antes só o autor sabia. Explicações dentro do app derivam de fontes registradas (vídeos, artigos, documentação) ou do próprio código — nunca de invenção.

## Classificação: `educativo:`

Registre a classificação em um único lugar por app: o `README.md` ou `DESIGN.md` do repositório, ou a nota do projeto em um sistema de notas. Formato:

```
educativo: sim | parcial | nao
```

Use valores sem acento (`nao`, não `não`) para comparações em scripts.

| Valor | Obrigações no app |
|---|---|
| `sim` | Plano Educativo completo: tour inicial, tooltips conceituais, painéis "sobre este conceito", diagramas animados, glossário, checkpoints de compreensão, atribuição de fontes |
| `parcial` | Mínimo: tooltips conceituais + glossário + atribuição de fontes |
| `nao` | Nada. Não adicionar ruído educativo a apps não educativos |

Pergunte ao dono, uma única vez, quando o campo estiver ausente:

> Este app é educativo?
> - `sim` — experiência de ensino completa
> - `parcial` — mínimo: tooltips explicativos + glossário + fontes
> - `nao` — sem elementos de ensino

Não pergunte de novo enquanto o campo estiver preenchido. Reclassificar é decisão do dono.

## Gatilho A — app novo ou melhoria solicitada

1. Antes de fechar o planejamento de um app novo, ou de uma melhoria em app existente, verifique o campo `educativo:`.
2. Se ausente, faça a pergunta única acima.
3. Registre a resposta e siga. Para `sim` ou `parcial`, o plano precisa incluir o Plano Educativo (Gatilho B) como etapa incremental.

## Gatilho B — Plano Educativo (exigido antes de implementar UI)

Em apps educativos, antes de qualquer implementação de interface, o `DESIGN.md` do repositório deve conter a seção **"Plano Educativo"**:

1. **Aluno-alvo:** o que o usuário deve conseguir explicar ou decidir depois de usar o app.
2. **Tabela conceito → fonte → elemento:**

   | Conceito a ensinar | Fonte (URL/registro) | Elemento de UI | Prioridade |
   |---|---|---|---|
   | ex.: P/VP de um FII | https://exemplo.com/video | tooltip na métrica + painel "Sobre este ativo" | P1 |

3. **Roadmap incremental:** o plano inteiro é exigido de uma vez; a implementação entra como tarefas do roadmap. O app pode nascer com poucos elementos e crescer — nunca bloqueie uma feature funcional para ensinar tudo de uma vez.

## Gatilho C — "me ensine X sobre este app"

Quando o dono pedir ensino pontual (app educativo ou não):

1. Responda na estrutura: **o que é → por que importa → onde aparece no app → como validar com os próprios olhos → fonte** (se registrada).
2. Se o conceito não tiver fonte registrada, proponha adicionar a linha correspondente à tabela "Fontes de Aprendizagem".
3. Se a explicação revelar um elemento educativo ausente que valha a pena, registre a sugestão no roadmap — não implemente sem plano aprovado.

## Catálogo de elementos educativos

Padrões aprovados. Nomes em inglês apenas em código; texto visível sempre no idioma do produto.

1. **Tooltip contextual** — explica o *porquê* do número ou campo existir, não repete o óbvio. Máximo 2 frases.
2. **Tour de onboarding** — coach marks no primeiro acesso; sempre pulável; reapresentável por um `?` global.
3. **Painel "Sobre este conceito"** — drawer ou modal com 1 parágrafo + analogia + exemplo com dados reais da tela quando possível.
4. **Diagrama/fluxo animado** — mostra por onde dados e processos andam; animação com função pedagógica, não decoração.
5. **Glossário** — busca por termo do domínio; cada verbete linka sua fonte.
6. **Modo professor / iniciante** — toggle de densidade explicativa (iniciante mostra mais; professor reduz depois da curva de aprendizado).
7. **Checkpoint de compreensão** — mini-pergunta pontual após explicar um conceito; quiz leve, sem nota, sem punição.
8. **Atribuição de fonte** — "aprendido no vídeo X" linkável em cada conceito ensinado.
9. **Empty state educativo** — sem dados, o vazio ensina o que aquele dado significará quando existir.
10. **"Explique este resultado"** — botão ao lado de números calculados que abre o passo a passo do cálculo com os dados da tela.
11. **Divulgação progressiva** — campos avançados permanecem ocultos até o conceito correspondente ser explicado.

## Fontes externas (vídeos, artigos, docs)

Fluxo para transformar uma fonte em conteúdo ensinável:

1. Registre a URL na tabela "Fontes de Aprendizagem" do app.
2. Tente extrair a transcrição (melhor esforço):

   ```bash
   # dependências, instale apenas se faltarem:
   python3 -m pip install --user --break-system-packages yt-dlp curl-cffi
   yt-dlp --js-runtimes node \
     --extractor-args "youtube:player_client=android" \
     --skip-download --write-auto-subs --sub-langs "pt" \
     --sub-format vtt --sleep-requests 5 \
     -o "docs/aprendizagem/fontes/%(id)s.%(ext)s" "URL_DO_VIDEO"
   ```

   - Vídeo em inglês: `--sub-langs "en"`.
   - `curl-cffi` habilita impersonation no download das legendas; sem ele, `HTTP 429` é mais provável.
   - Em lote: um vídeo por vez, com 60–240 s entre tentativas. O 429 vem do endpoint de legendas e costuma ser temporário por IP.
   - Converta o VTT em texto legível (remova timestamps e linhas duplicadas consecutivas) antes de destilar.
3. **Limitação conhecida:** se o `HTTP 429` persistir, ou a plataforma exigir login, não use cookies de navegador nem contorne autenticação. Alternativa: o dono cola a transcrição em `docs/aprendizagem/fontes/<id>.md` e o fluxo segue do passo 4.
4. Destile da transcrição: conceitos, definições, analogias e números-exemplo; preencha a tabela conceito → fonte → elemento.
5. **Nunca invente conceito ausente das fontes registradas ou do código do app.** Em dúvida, marque o verbete como `a validar` e pergunte ao dono.

Transcrições brutas ficam fora do versionamento (ver `.gitignore`): versione o conceito derivado e o link, não o texto de terceiro.

## Regras de conteúdo

- Idioma: o do produto; exemplos e textos da UI no mesmo idioma.
- Tom: informal, direto, com analogias do cotidiano — mas **sério**: sem piadas, sem deboche, sem infantilizar o usuário.
- Tooltip: máximo 2 frases, explicando o porquê.
- Painel de conceito: 1 parágrafo + analogia + exemplo com dados reais sempre que possível.
- Nunca bloquear o fluxo: tour com "pular", densidade controlável, sem modal obrigatório.
- Todo conceito ensinado precisa ser rastreável a uma fonte registrada ou ao código do próprio app.

## Antipadrões

- Tooltip óbvio ("Botão Salvar: salva").
- Texto condescendente ou jargão não explicado.
- Tour obrigatório sem skip; animação decorativa sem função pedagógica.
- Adicionar ensino em app classificado `nao`.
- Ensinar conceito sem fonte registrada (invenção).
- Refazer a pergunta "é educativo?" com o campo já preenchido.

## Integração com fluxos de trabalho

- **Planejamento:** a entrevista de planejamento pergunta o campo `educativo:` antes de fechar escopo; a spec e os tickets nascem incorporando os conceitos a ensinar.
- **Tickets:** cada ticket educativo referencia o conceito da tabela e a fonte correspondente.
- **Revisão:** rejeite elemento educativo sem fonte, sem skip ou que repita o óbvio.

## Conteúdo privado

Não coloque no `SKILL.md` dados do seu setup: caminhos de máquina, nomes de pessoas, IDs de vídeos curados, comandos internos. Eles vão em `local/overlay.md` (ignorado pelo git) — veja `overlay.example.md`.
