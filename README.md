# IFFVocation

**Jogo educativo para descobrir qual curso técnico do IFF combina com você.**

## Sobre o projeto

O IFFVocation é um jogo 2D de exploração, em visão de cima (*top-down*), para estudantes que querem ingressar no Instituto Federal Fluminense (IFF) e ainda não sabem qual curso técnico escolher.

O jogador passeia pelo ambiente, conversa com um professor de cada curso e encara um minigame que mostra, de forma leve, o que se faz naquela área. O jogo não diz qual curso escolher: ele apresenta as opções para que o próprio estudante descubra de qual gosta mais.

**Cursos apresentados:** Administração, Eletrotécnica, Informática, Mecânica e Química.

O projeto foi desenvolvido como Trabalho de Conclusão de Curso (TCC) do curso técnico em Informática do IFF.

## Como jogar

1. Abra a página de [releases](../../releases) e baixe o arquivo `.zip` da versão mais recente (seção *Assets*).
2. Extraia o `.zip` em uma pasta.
3. Execute o arquivo `.exe` da pasta.

**Requisitos:** Windows (64 bits), teclado e mouse. Não precisa de internet.

O jogo abre em tela cheia. Para fechar, use `Alt + F4`.

## Controles

| Ação | Tecla |
|---|---|
| Andar | `W` `A` `S` `D` |
| Conversar com um personagem e avançar o diálogo | `E` |
| Navegar no menu | `W` / `S` ou setas, e `E` ou `Enter` para confirmar |
| Jogar os minigames | Mouse |
| Sair de um minigame | `Esc` |

## Como o jogo funciona

O percurso do jogador é:

**Menu → Tutorial → Lobby → Sala do curso → Professor → Minigame → volta à sala**

Cada sala de curso tem um professor. Ao terminar a conversa com ele, o minigame do curso é aberto. Ao concluir ou sair, o jogador volta para o mesmo lugar da sala.

| Curso | Minigame | Como funciona |
|---|---|---|
| Eletrotécnica | Fios | Ligue cada fio ao conector da mesma cor. |
| Mecânica | Solda | Mantenha o maçarico dentro do círculo enquanto ele percorre a emenda. |
| Informática | Montagem de PC | Encaixe a CPU no soquete da placa-mãe, entre várias peças. |
| Química | Erupção | Coloque as pastilhas no tubo e solte todas juntas no momento certo. |
| Administração | Central de distribuição | Mande cada caixa da esteira para o setor correto. |

## Rodar e editar o projeto

1. Instale o [GameMaker](https://gamemaker.io) na versão LTS 2026 (desenvolvido com IDE v2026.0.0.16 e *runtime* v2026.0.0.23).
2. Clone o repositório:
   ```bash
   git clone https://github.com/DaviCortes-28/Jogo-TCC
   ```
3. Abra o arquivo `.yyp` da raiz no GameMaker.
4. Clique em **Executar** (▶). A primeira sala do projeto é o menu.

### Estrutura

```
.
├── Objects/    # jogador, câmera, diálogo, NPCs, portas, menu, áudio e minigames
├── Rooms/      # menu, tutorial, lobby, salas de curso e salas de minigame
├── Sprites/    # personagens, móveis e objetos
├── Tilesets/   # conjuntos de tiles dos cenários
├── Audio Group/     # músicas e efeitos sonoros
├── Scripts/    # funções compartilhadas (ex.: minigame_concluir)
├── Fonte/      # fonte dos textos
└── *.yyp       # arquivo do projeto GameMaker
```
## Versões

O projeto usa [versionamento semântico](https://semver.org/lang/pt-BR/) (`MAJOR.MINOR.PATCH`): versões `0.x` foram protótipos, e a `1.0.0` é o jogo completo e jogável do início ao fim. O histórico de cada etapa está nas [releases](../../releases) e nas *tags* do repositório.

## Limitações e próximos passos

- O jogo não tem tela final de resultado. O desempenho nos minigames já é registrado, mas ainda não é usado.
- Não há sistema de salvamento, por ser uma experiência curta.
- Só há versão para Windows, e os minigames exigem mouse.
- O jogo ainda não foi testado com o público-alvo (estudantes do ensino médio).

## Créditos

Preencha esta tabela com os mesmos dados da tela de Créditos do jogo. Recursos com licença CC-BY exigem citar autor, título, licença e link.

| Recurso | Autor | Licença | Link |
|---|---|---|---|
| Tileset e sprites (cenários e professores) | LimeZu - Modern Interiors | CC0 | https://limezu.itch.io/moderninteriors/devlog/244045/free-version-overview-18042021-update |
| Tileset do lobby | Alice Cardoso | CC0 | - |
| Música do menu | Bleyko | CC0 | https://prnt.sc/jyYYVuRsNW6b |
| Música do jogo | Bleyko | CC0 | https://prnt.sc/jyYYVuRsNW6b |
| Sons de passos | Kenney(desconhecido) | CC0 | https://kenney.nl/assets/rpg-audio |
| Sprites do personagem principal | Alice Cardoso | CC0 | - |

Os gráficos dos minigames foram desenhados por código com ajuda de uma IA como o Claude, sem imagens externas.



## Licença

Os recursos de terceiros (tilesets, sprites, músicas e sons) mantêm as licenças originais de cada autor, listadas em Créditos.

## Autoria

Desenvolvido por Davi Pedro Côrtes Pinto, Alice Cardoso Godinho, Davi Augusto e Estevão Ribeiro, sob orientação de Guilherme Godoy, no Instituto Federal Fluminense Campus Itaperuna.
