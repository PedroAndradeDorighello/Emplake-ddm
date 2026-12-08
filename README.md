# Emplake

Jogo de equações com quatro dígitos: você recebe um número de 1000 a 9999 e coloca sinais
matemáticos nos espaços entre os dígitos, sem mudar a ordem deles, até os dois lados do `=` ficarem iguais.
Exemplo: `5467` → `5 − 4 = |6 − 7|`.

Trabalho da disciplina **Desenvolvimento para Dispositivos Móveis**: engenharia reversa do
[Emplake original](https://www.cyan-lang.org/emplake/), cujos direitos são do professor Walter Alexandre Carnielli.

- **Jogar na web:** <https://emplake-ddm.web.app>
- **Código:** <https://github.com/PedroAndradeDorighello/Emplake-ddm>

**Integrantes:** Pedro Andrade Dorighello e Gustavo Rossini Ports

---

## Como jogar

1. Toque num espaço entre os dígitos (ele acende) e toque num sinal, ou arraste o sinal direto para o espaço.
2. Coloque um `=` onde a igualdade fizer sentido. Espaços vazios juntam dígitos (`3` e `4` viram `34`).
3. Toque em **Verificar**. A fórmula aparece em LaTeX logo abaixo, com divisão escrita como `n/m`.

Travou? A lâmpada dá até 3 dicas (onde fica o `=`, mais um sinal, a solução completa), e cada uma custa 1 ponto.
Também dá para **desfazer**, **limpar** ou **pular** o número, e **tocar duas vezes** num sinal da equação o remove. Na primeira vez, um tutorial guiado mostra o caminho.

No computador há atalhos: digite os sinais, use `←` `→` para escolher o espaço, `Backspace` para apagar,
`Ctrl+Z` para desfazer e `Enter` para verificar.

### Níveis

| Nível | Operadores |
|---|---|
| Fácil | `+ − × ÷ ( ) √ ∛ ! ** \|x\| ⌊x⌋ ⌈x⌉` (única com divisão não inteira) |
| Intermediário | `+ − × ÷ ( ) √ ∛ ! ** \|x\|` |
| Avançado | `+ − × ÷ ( ) √ ! \|x\|` |
| Difícil | `+ − × ÷ ( ) \|x\|` |

Só aparecem números que têm solução no nível escolhido e que você ainda não resolveu.

### Dificuldade do número

Além das ferramentas, dá para escolher a dificuldade **do número**, pela lista de complexidade do professor
(`allSolutions-9676-rank.txt`, da pasta Emplake-data do AVA). Todo número mostra um selo com o nível e a
complexidade, e números mais difíceis valem pontos extras.

| Número | Complexidade | Bônus |
|---|---|---|
| Fácil | 1–6 | — |
| Intermediário | 7–11 | +1 |
| Difícil | 12–15 | +2 |
| Muito difícil | 16–17 | +3 |
| Dificílimo | fora da lista | +4 |

Combinações sem nenhum número (por exemplo, ferramentas Difíceis com número Muito difícil) aparecem desabilitadas.
A tabela usada pelo app é gerada por `dart run tool/gen_complexity.dart` a partir do arquivo do professor, que fica
em `tool/data/` e não vai para o repositório, porque contém as respostas.

### Modos de jogo

| Modo | Como funciona |
|---|---|
| **Clássico** | Números aleatórios no seu nível, com pontos a cada solução. |
| **Desafio diário** | O mesmo número para todo mundo no dia, cronometrado (+30 s por dica), com ranking dos 10 mais rápidos. |
| **Contra o relógio** | 3 minutos para resolver o máximo de números, com recorde por nível. |
| **Zen** | Sem pontos e com dicas livres, só para praticar. |
| **Número escolhido** | Você digita qualquer número de 1000 a 9999 e o app diz se ele tem solução no nível. |
| **Sequência** | Acertos seguidos multiplicam os pontos (×2 a cada 3, até ×4); pular ou pedir dica zera a sequência. |
| **Melhor solução** | Cada sinal tem um custo (+ − 1; × ÷ 2; ** ! √ ∛ e parênteses 3), o mesmo da lista do professor. A meta é a complexidade mínima do número; quanto mais perto dela, mais pontos (até 10), e dá para "tentar melhorar" o mesmo número. |

---

## Funcionalidades

- **Login opcional** com e-mail e senha ou Google (Firebase Auth + `firebase_ui_auth`), na mesma tela de criar conta.
  Dá para jogar sem conta; o progresso do convidado passa para a conta no primeiro login.
- **Conta:** mostra o e-mail, a forma de login e as estatísticas, e permite sair.
- **23 idiomas com bandeiras**, via `flutter_localizations` + arquivos ARB: árabe, bengali, mandarim, alemão,
  inglês, filipino, francês, hindi, indonésio, italiano, javanês, japonês, coreano, malaiala, panjabi ocidental,
  polonês, português, russo, espanhol, tâmil, turco, urdu e vietnamita. Árabe, urdu e panjabi (shahmukhi) ficam
  da direita para a esquerda, mas a equação continua da esquerda para a direita.
- **Configurações:** claro, escuro ou do sistema (padrão), paletas com prévia, cor semente própria (roda de
  cores), tipo e tamanho da fonte, efeitos sonoros e música (tudo começa desligado).
- **Identidade "Lousa e giz":** no escuro, lousa verde com moldura de madeira e gizes coloridos; no claro,
  papel quadriculado com tinta azul.
- **Progresso:** anéis de conclusão por nível e um mapa dos 9000 números. Tocar num número resolvido mostra a
  sua solução, passo a passo.
- **Nuvem:** pontuação, números resolvidos e pulados, soluções, preferências e ranking diário no Firestore,
  lidos com `FutureBuilder` e um indicador de carregamento próprio.
- **Animações:** confete no acerto, tremida no erro, pontuação contando, entrada das peças, fundo animado no
  login, barra de navegação curva.
- **Som:** música de fundo original (gerada por `tool/gen_music.py`, sem trechos de terceiros) e efeitos
  sintetizados no próprio app.
- **Telas adaptáveis:** celular, tablet e desktop (com duas colunas em telas largas); volta à última tela ao
  reabrir o app.

---

## Tecnologias

Flutter (web, Android e iOS) · `flutter_riverpod` (estado) · `go_router` (rotas) · Firebase Auth, Cloud
Firestore e Hosting · `firebase_ui_auth` · `flutter_math_fork` (LaTeX) · `curved_navigation_bar` ·
`google_fonts` · `audioplayers` · `loading_animation_widget` · `shared_preferences`.

## Estrutura

```
lib/
  core/        idiomas, nomes da equipe, fallback de localização
  l10n/        traduções (.arb) e código gerado
  models/      número/equação, níveis, modos, progresso
  providers/   estado com Riverpod (jogo, conta, configurações, tutorial)
  router/      rotas com go_router
  screens/     login, jogo, progresso, conta, configurações
  services/    avaliador de expressões, solver, LaTeX, Firestore, som, desafio diário
  theme/       tema e identidade visual
  widgets/     tabuleiro, paleta, dicas, tutorial, modos, animações
test/          testes do avaliador, solver, LaTeX, modos e preferências
tool/          geradores dos números solúveis e da música
```

## Rodar localmente

Requer Flutter estável (o CI usa 3.47.9).

```bash
flutter pub get
flutter run -d chrome        # web
flutter test                 # testes
```

## Publicação

- **Site:** a cada push na `main`, o GitHub Actions (`.github/workflows/firebase-hosting-merge.yml`) faz
  `flutter build web` e publica no Firebase Hosting. Pull requests ganham um link de prévia.
- **Regras do Firestore** (incluem o ranking diário): publicadas à mão quando `firestore.rules` muda.

  ```bash
  firebase deploy --only firestore:rules
  ```
