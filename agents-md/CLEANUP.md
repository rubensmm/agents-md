# Limpeza de Execução Anterior

Este guia explica como limpar uma execução anterior e começar uma nova análise em um repositório diferente.

## Quando Limpar

Você deve limpar uma execução anterior quando:

- ✅ Quer analisar um **novo repositório**
- ✅ Quer **refazer** a análise do mesmo repositório
- ✅ Os outputs estão **confusos ou inconsistentes**
- ✅ Quer **liberar espaço** removendo resultados antigos

## O que é Limpo

### Outputs Intermediários

Estes arquivos são gerados durante a execução e **NÃO devem ser commitados** (já estão no `.gitignore`):

- `scanner/OUTPUT.md` - Metadados do projeto
- `analyzer/OUTPUT.md` - Análise de padrões
- `draft/OUTPUT.md` - AGENTS.md gerado
- `verify/OUTPUT.md` - Avaliação de qualidade
- `propose/OUTPUT.md` - Recomendações

### Arquivos HUMAN.md Criados Automaticamente

Os arquivos `{AGENT}_HUMAN.md` criados automaticamente pelos agentes anteriores contêm dados específicos de projetos e **NÃO devem ser commitados** (já estão no `.gitignore`).

**IMPORTANTE**: 
- Templates originais (já commitados) continuam sendo rastreados pelo git
- Novos HUMAN.md criados automaticamente serão ignorados pelo `.gitignore`
- O script `cleanup.sh` remove automaticamente os HUMAN.md criados automaticamente

### Pasta OUTPUTS/

A pasta `OUTPUTS/` contém os resultados finais organizados por projeto:

```
OUTPUTS/
└── {project_name}/
    └── AGENTS.md
```

Você pode limpar:
- ✅ Tudo em `OUTPUTS/`
- ✅ Apenas um projeto específico

### Arquivos Preservados

Estes arquivos **NUNCA** são removidos e **devem ser commitados**:

- ✅ `{AGENT}_SYSTEM.md` - Prompts do sistema
- ✅ `{AGENT}_HUMAN.md` templates originais (já commitados)
- ✅ `examples/EXAMPLE_OUTPUT.md` - Exemplos
- ✅ `ORCHESTRATOR.md` - Orquestrador principal
- ✅ `README.md`, `CLEANUP.md` e outros arquivos de documentação
- ✅ `scripts/cleanup.sh` - Script de limpeza
- ✅ `.gitignore` - Configuração do git

## Verificação Antes de Commitar

**CRÍTICO**: Antes de fazer commit, verifique se não há dados de projetos específicos:

```bash
# Verificar se há OUTPUT.md não ignorados
git status

# Verificar se há HUMAN.md com dados de projetos específicos
grep -r "/home/rubensmm/projetos/" scanner/ analyzer/ draft/ verify/ propose/ 2>/dev/null || echo "Nenhum caminho específico encontrado"

# Executar limpeza antes de commitar
./scripts/cleanup.sh --all
```

**O que NÃO deve aparecer no commit**:
- ❌ Caminhos absolutos de projetos específicos
- ❌ OUTPUT.md de qualquer agente
- ❌ Conteúdo de OUTPUTS/
- ❌ HUMAN.md criados automaticamente com dados de projetos

## Como Usar o Script de Limpeza

### Opção 1: Limpeza Completa (Recomendado para Nova Execução)

Limpa tudo para começar do zero:

```bash
./scripts/cleanup.sh --all
```

Isso remove:
- Todos os `OUTPUT.md` dos agentes
- Todos os `{AGENT}_HUMAN.md` criados automaticamente
- Toda a pasta `OUTPUTS/`

### Opção 2: Limpar Apenas Outputs Intermediários

Mantém os resultados finais em `OUTPUTS/` mas limpa os outputs intermediários:

```bash
./scripts/cleanup.sh --intermediate-only
```

Útil quando:
- Você quer refazer a análise mas manter resultados anteriores
- Os outputs intermediários estão inconsistentes

### Opção 3: Limpar Apenas OUTPUTS/

Mantém os outputs intermediários mas limpa os resultados finais:

```bash
./scripts/cleanup.sh --outputs-only
```

Útil quando:
- Você quer manter os outputs intermediários para debug
- Quer limpar apenas os resultados finais

### Opção 4: Limpar Projeto Específico

Remove apenas um projeto específico de `OUTPUTS/`:

```bash
./scripts/cleanup.sh --project ai-agent-service
```

Útil quando:
- Você tem múltiplos projetos em `OUTPUTS/`
- Quer remover apenas um resultado específico

### Opção 5: Restaurar Templates Vazios

Após limpar, você pode restaurar templates vazios:

```bash
./scripts/cleanup.sh --all --restore-templates
```

Isso cria arquivos `OUTPUT.md` vazios para cada agente.

## Processo Manual Alternativo

Se preferir fazer manualmente ou o script não funcionar:

### 1. Limpar Outputs Intermediários

```bash
# Remover OUTPUT.md de todos os agentes
rm scanner/OUTPUT.md
rm analyzer/OUTPUT.md
rm draft/OUTPUT.md
rm verify/OUTPUT.md
rm propose/OUTPUT.md

# Remover HUMAN.md criados automaticamente (opcional)
# Verifique se foram criados automaticamente antes de remover
```

### 2. Limpar OUTPUTS/

```bash
# Limpar tudo
rm -rf OUTPUTS/*

# Ou limpar projeto específico
rm -rf OUTPUTS/ai-agent-service
```

### 3. Restaurar Templates (Opcional)

Os templates serão criados automaticamente quando os agentes executarem, mas você pode criar arquivos vazios:

```bash
touch scanner/OUTPUT.md
touch analyzer/OUTPUT.md
touch draft/OUTPUT.md
touch verify/OUTPUT.md
touch propose/OUTPUT.md
```

## Processo Completo para Nova Execução

Siga estes passos para começar uma nova análise:

### Passo 1: Limpar Execução Anterior

```bash
./scripts/cleanup.sh --all
```

### Passo 2: Atualizar REPOSITORY_PATH

Abra `ORCHESTRATOR.md` e atualize o caminho do repositório:

```markdown
REPOSITORY_PATH="/caminho/para/novo/repositorio"
```

### Passo 3: Iniciar Nova Execução

1. Abra `scanner/SCANNER_HUMAN.md` no Cursor
2. Siga as instruções para executar o Scanner Agent
3. O fluxo continuará automaticamente através dos agentes

## Boas Práticas

### ✅ Faça

- **Limpe antes de cada nova execução** para evitar confusão
- **Mantenha OUTPUTS/** se quiser preservar resultados anteriores
- **Use `--project`** para limpar apenas projetos específicos
- **Verifique REPOSITORY_PATH** antes de começar nova execução

### ❌ Evite

- **Não limpe** `{AGENT}_SYSTEM.md` - são os prompts do sistema
- **Não limpe** `examples/` - são exemplos importantes
- **Não limpe** arquivos de documentação (`README.md`, `ORCHESTRATOR.md`, etc.)
- **Não execute** sem limpar se mudou de repositório

## Troubleshooting

### Script não executa

```bash
# Tornar executável
chmod +x scripts/cleanup.sh

# Executar
./scripts/cleanup.sh --all
```

### Erro de permissão

```bash
# Verificar permissões
ls -l scripts/cleanup.sh

# Corrigir se necessário
chmod +x scripts/cleanup.sh
```

### Arquivos não são removidos

- Verifique se você está no diretório correto (`/home/rubensmm/projetos/agents-md`)
- Verifique se os arquivos existem antes de tentar removê-los
- Use `ls` para listar arquivos antes de limpar

### Quer manter alguns outputs

Use opções específicas:
- `--intermediate-only` para manter OUTPUTS/
- `--outputs-only` para manter outputs intermediários
- `--project <nome>` para limpar apenas um projeto

## Exemplos de Uso

### Cenário 1: Nova Execução Completa

```bash
# Limpar tudo
./scripts/cleanup.sh --all --restore-templates

# Atualizar ORCHESTRATOR.md com novo REPOSITORY_PATH
# Começar pelo Scanner Agent
```

### Cenário 2: Refazer Análise Mantendo Resultados Anteriores

```bash
# Limpar apenas outputs intermediários
./scripts/cleanup.sh --intermediate-only

# OUTPUTS/ permanece intacto
# Começar pelo Scanner Agent novamente
```

### Cenário 3: Limpar Projeto Específico

```bash
# Remover apenas um projeto
./scripts/cleanup.sh --project projeto-antigo

# Outros projetos em OUTPUTS/ permanecem
```

### Cenário 4: Limpar Apenas Resultados Finais

```bash
# Limpar OUTPUTS/ mas manter outputs intermediários
./scripts/cleanup.sh --outputs-only

# Útil para debug - outputs intermediários permanecem
```

## Verificação Pós-Limpeza

Após limpar, verifique:

```bash
# Verificar se OUTPUT.md foram removidos
ls scanner/OUTPUT.md analyzer/OUTPUT.md draft/OUTPUT.md verify/OUTPUT.md propose/OUTPUT.md

# Verificar OUTPUTS/
ls OUTPUTS/

# Verificar se SYSTEM.md ainda existem (devem existir)
ls scanner/SCANNER_SYSTEM.md analyzer/ANALYZER_SYSTEM.md
```

---

**Última atualização**: Dezembro 2024  
**Script**: `scripts/cleanup.sh`  
**Documentação**: Este arquivo (`CLEANUP.md`)

