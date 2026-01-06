# Agents-MD - Sistema de Geração de AGENTS.md

Sistema multi-agente para gerar e manter arquivos AGENTS.md automaticamente usando os agentes do Cursor.

## Visão Geral

Este projeto fornece uma estrutura completa para executar 5 agentes especializados que analisam um repositório e geram um documento AGENTS.md completo e detalhado.

## O que é AGENTS.md?

AGENTS.md é um formato especializado de documentação que ajuda assistentes de IA (como Cursor, GitHub Copilot, Claude) a entender rapidamente um codebase e trabalhar efetivamente dentro dele.

## Estrutura do Projeto

```
agents-md/
├── ORCHESTRATOR.md          # 🎬 Orquestrador principal
├── README.md                # Este arquivo
├── .cursor-config.yaml      # Configuração do Cursor (opcional)
│
├── scanner/                 # Agente 1: Scanner
├── analyzer/                # Agente 2: Analyzer
├── draft/                   # Agente 3: Draft
├── verify/                  # Agente 4: Verify
├── propose/                 # Agente 5: Propose
│
├── OUTPUTS/                 # Resultados finais organizados por projeto
├── scripts/                 # Scripts utilitários (cleanup.sh)
├── cache/                   # Cache inteligente
├── sessions/                # Histórico de execuções
└── docs/                    # Documentação detalhada
```

## Como Começar

### Primeira Execução

1. **Leia o ORCHESTRATOR.md**: Este é o arquivo principal que explica todo o fluxo
2. **Defina o repositório**: Configure o `REPOSITORY_PATH` no ORCHESTRATOR.md
3. **Comece pelo Scanner**: Abra `scanner/SCANNER_HUMAN.md` e siga as instruções
4. **Execute em sequência**: Cada agente cria automaticamente o próximo HUMAN.md

### Nova Execução (Repositório Diferente)

1. **Limpe execução anterior**: Execute `./scripts/cleanup.sh --all` para limpar outputs anteriores
2. **Atualize REPOSITORY_PATH**: Configure o novo caminho no ORCHESTRATOR.md
3. **Comece pelo Scanner**: Abra `scanner/SCANNER_HUMAN.md` e siga as instruções

**Dica**: Consulte [`CLEANUP.md`](CLEANUP.md) para mais opções de limpeza.

## Fluxo de Execução

```
Scanner → Analyzer → Draft → Verify → Propose
```

Cada agente:
- Lê o output do anterior (em formato Markdown estruturado)
- Executa sua análise específica
- Gera output em Markdown estruturado e legível
- Cria automaticamente o próximo `{AGENT}_HUMAN.md`

### Agentes e suas Responsabilidades

1. **Scanner**: Extrai metadados e estrutura do repositório
2. **Analyzer**: Identifica padrões, anti-padrões e convenções
3. **Draft**: Gera o AGENTS.md completo (3000-5000 palavras)
4. **Verify**: Avalia qualidade do AGENTS.md gerado
5. **Propose**: Gera recomendações de melhorias e cria o resultado final em `OUTPUTS/`

## Pré-requisitos

- **Cursor IDE** com agentes habilitados
- **Acesso ao repositório** a ser analisado (leitura)
- **Conhecimento básico** de Markdown (todos os outputs são em Markdown)

## Formato de Outputs

Todos os outputs são gerados em **formato Markdown estruturado** (não JSON), tornando-os:

- ✅ **Legíveis**: Fácil de ler e entender
- ✅ **Editáveis**: Podem ser editados diretamente no Cursor
- ✅ **Versionáveis**: Git diffs são mais claros
- ✅ **Acessíveis**: Não precisa parsear JSON

### Estrutura dos Outputs

- **Scanner**: Markdown com seções (Informações Básicas, Arquivos Chave, Dependências, etc.)
- **Analyzer**: Markdown com seções (Visão Geral, Padrões, Anti-Padrões, Convenções, etc.)
- **Draft**: AGENTS.md completo diretamente em Markdown (sem wrapper)
- **Verify**: Markdown com seções (Scores, Pontos Fortes, Issues, Recomendações, etc.)
- **Propose**: Markdown com seções (P0, P1, P2, Análise de Gaps, etc.)

## Documentação

- **[ORCHESTRATOR.md](ORCHESTRATOR.md)**: Guia completo de orquestração
- **[CLEANUP.md](CLEANUP.md)**: Como limpar execução anterior e começar nova análise
- **[docs/WORKFLOW.md](docs/WORKFLOW.md)**: Fluxo de trabalho detalhado
- **[docs/PROMPT_TEMPLATE.md](docs/PROMPT_TEMPLATE.md)**: Template para prompts
- **[docs/CACHING_STRATEGY.md](docs/CACHING_STRATEGY.md)**: Estratégia de cache
- **[docs/CURSOR_SHORTCUTS.md](docs/CURSOR_SHORTCUTS.md)**: Atalhos do Cursor

## Resultado Final

Após executar todos os 5 agentes, você terá:

### Outputs Intermediários (em cada pasta do agente)

- `scanner/OUTPUT.md`: Metadados completos do projeto (Markdown)
- `analyzer/OUTPUT.md`: Análise de padrões e convenções (Markdown)
- `draft/OUTPUT.md`: AGENTS.md completo (3000-5000 palavras, Markdown)
- `verify/OUTPUT.md`: Avaliação de qualidade com scores (Markdown)
- `propose/OUTPUT.md`: Recomendações para melhorias (Markdown)

### Resultado Final (Pronto para Uso)

- **`OUTPUTS/{project_name}/AGENTS.md`**: AGENTS.md final organizado por projeto

Este arquivo é criado automaticamente pelo Propose Agent (último agente) e está pronto para ser usado no repositório analisado.

**Para usar**:
1. Copie `OUTPUTS/{project_name}/AGENTS.md` para o repositório como `AGENTS.md`
2. Ou use diretamente do `OUTPUTS/` se preferir manter histórico de versões

## Limpeza e Manutenção

### Limpar Execução Anterior

Para começar uma nova análise em um repositório diferente:

```bash
# Limpar tudo
./scripts/cleanup.sh --all

# Ou apenas outputs intermediários (manter OUTPUTS/)
./scripts/cleanup.sh --intermediate-only

# Ver todas as opções
./scripts/cleanup.sh --help
```

**Consulte [`CLEANUP.md`](CLEANUP.md)** para documentação completa sobre limpeza.

### Estrutura de Cada Agente

Cada agente tem a seguinte estrutura:

```
{agent}/
├── {AGENT}_SYSTEM.md      # Prompt do sistema (não modificar)
├── {AGENT}_HUMAN.md        # Instruções (criado automaticamente pelo agente anterior)
├── OUTPUT.md               # Output gerado (Markdown estruturado)
└── examples/
    └── EXAMPLE_OUTPUT.md   # Exemplo do formato esperado
```

## Suporte

Para dúvidas ou problemas:

1. **Consulte a documentação**:
   - [`ORCHESTRATOR.md`](ORCHESTRATOR.md) - Guia completo de orquestração
   - [`CLEANUP.md`](CLEANUP.md) - Como limpar e começar nova execução
   - [`docs/WORKFLOW.md`](docs/WORKFLOW.md) - Fluxo de trabalho detalhado

2. **Verifique os exemplos**: `*/examples/EXAMPLE_OUTPUT.md`

3. **Revise troubleshooting**: Seção "When Stuck" no ORCHESTRATOR.md

## Comandos Úteis

```bash
# Limpar execução anterior
./scripts/cleanup.sh --all

# Limpar apenas outputs intermediários
./scripts/cleanup.sh --intermediate-only

# Limpar projeto específico em OUTPUTS/
./scripts/cleanup.sh --project nome-do-projeto

# Ver ajuda do script
./scripts/cleanup.sh --help
```

## Estrutura Detalhada

```
agents-md/
├── ORCHESTRATOR.md          # 🎬 Orquestrador principal
├── README.md                # Este arquivo
├── CLEANUP.md               # Guia de limpeza
├── .cursor-config.yaml      # Configuração do Cursor (opcional)
│
├── scanner/                 # Agente 1: Scanner
│   ├── SCANNER_SYSTEM.md    # Prompt do sistema
│   ├── SCANNER_HUMAN.md     # Instruções (criado automaticamente)
│   ├── OUTPUT.md            # Metadados do projeto (Markdown)
│   └── examples/
│       └── EXAMPLE_OUTPUT.md
│
├── analyzer/                # Agente 2: Analyzer
│   ├── ANALYZER_SYSTEM.md
│   ├── ANALYZER_HUMAN.md    # Criado pelo Scanner
│   ├── OUTPUT.md            # Padrões e convenções (Markdown)
│   └── examples/
│
├── draft/                   # Agente 3: Draft
│   ├── DRAFT_SYSTEM.md
│   ├── DRAFT_HUMAN.md       # Criado pelo Analyzer
│   ├── OUTPUT.md            # AGENTS.md completo (Markdown)
│   └── examples/
│
├── verify/                  # Agente 4: Verify
│   ├── VERIFY_SYSTEM.md
│   ├── VERIFY_HUMAN.md      # Criado pelo Draft
│   ├── OUTPUT.md            # Avaliação de qualidade (Markdown)
│   └── examples/
│
├── propose/                 # Agente 5: Propose
│   ├── PROPOSE_SYSTEM.md
│   ├── PROPOSE_HUMAN.md     # Criado pelo Verify
│   ├── OUTPUT.md            # Recomendações (Markdown)
│   └── examples/
│
├── OUTPUTS/                  # 📁 Resultados finais
│   └── {project_name}/
│       └── AGENTS.md         # AGENTS.md final pronto para uso
│
├── scripts/                  # Scripts utilitários
│   └── cleanup.sh            # Script de limpeza
│
├── cache/                    # Cache inteligente
├── sessions/                 # Histórico de execuções
└── docs/                     # Documentação detalhada
    ├── WORKFLOW.md
    ├── PROMPT_TEMPLATE.md
    ├── CACHING_STRATEGY.md
    └── CURSOR_SHORTCUTS.md
```

## O que Commitar e o que Não Commitar

### ✅ Deve ser Commitado

- `{AGENT}_SYSTEM.md` - Prompts do sistema
- `{AGENT}_HUMAN.md` templates originais (já commitados)
- `examples/EXAMPLE_OUTPUT.md` - Exemplos de formato
- `ORCHESTRATOR.md`, `README.md`, `CLEANUP.md` - Documentação
- `scripts/cleanup.sh` - Scripts utilitários
- `.gitignore`, `.gitattributes` - Configuração do git
- `docs/` - Documentação detalhada

### ❌ NÃO Deve ser Commitado

Estes arquivos contêm dados específicos de projetos e estão no `.gitignore`:

- `{AGENT}/OUTPUT.md` - Outputs de agentes (dados de projetos específicos)
- `OUTPUTS/` - Resultados finais (AGENTS.md de projetos específicos)
- `{AGENT}_HUMAN.md` criados automaticamente (contêm dados de projetos)

**Antes de commitar**:
1. Execute `./scripts/cleanup.sh --all` para limpar dados de projetos
2. Verifique com `git status` que não há arquivos de projetos específicos
3. Consulte [`CLEANUP.md`](CLEANUP.md) para mais detalhes

## Licença

Este projeto faz parte do sistema agents-md-agent.


