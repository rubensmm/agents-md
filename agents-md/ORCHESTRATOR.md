# 🎬 Orquestrador Principal - Pipeline de Agentes

Este é o arquivo principal que orquestra a execução dos 5 agentes para gerar um AGENTS.md completo para um repositório.

## Visão Geral

Este sistema executa 5 agentes em sequência, cada um gerando um output que alimenta o próximo:

```
Scanner → Analyzer → Draft → Verify → Propose
```

Cada agente:
1. Lê o output do agente anterior (quando aplicável)
2. Executa sua análise/tarefa específica
3. Gera um output estruturado
4. **Cria automaticamente** o arquivo HUMAN.md do próximo agente

## Limpeza de Execução Anterior

**IMPORTANTE**: Se você já executou o pipeline anteriormente e quer analisar um novo repositório, limpe os outputs anteriores primeiro.

### Limpeza Rápida

```bash
# Limpar tudo para nova execução
./scripts/cleanup.sh --all
```

Isso remove:
- Todos os `OUTPUT.md` dos agentes
- Todos os `{AGENT}_HUMAN.md` criados automaticamente
- Toda a pasta `OUTPUTS/`

### Outras Opções de Limpeza

```bash
# Limpar apenas outputs intermediários (manter OUTPUTS/)
./scripts/cleanup.sh --intermediate-only

# Limpar apenas um projeto específico
./scripts/cleanup.sh --project nome-do-projeto

# Ver todas as opções
./scripts/cleanup.sh --help
```

Para mais detalhes, consulte [`CLEANUP.md`](CLEANUP.md).

## Configuração Inicial

Antes de começar, defina o caminho do repositório a ser analisado:

```bash
# Defina esta variável ou substitua no texto abaixo
REPOSITORY_PATH="/home/rubensmm/projetos/ai-agent-service"
```

**IMPORTANTE**: Substitua `REPOSITORY_PATH` abaixo pelo caminho real do repositório que você deseja analisar.

## Fluxo de Execução

### 1. Scanner Agent

**Arquivos**:
- Prompt do sistema: `scanner/SCANNER_SYSTEM.md`
- Instruções: `scanner/SCANNER_HUMAN.md`
- Output: `scanner/OUTPUT.md` (Markdown estruturado)

**O que faz**:
- Analisa a estrutura do repositório
- Extrai metadados (nome, linguagens, frameworks, build system)
- Identifica arquivos chave
- Detecta padrões Git (CI/CD, pre-commit)
- Extrai comandos (build, test, dev)

**Como executar**:
1. Abra `scanner/SCANNER_HUMAN.md` no Cursor
2. Siga as instruções contidas nele
3. O agente do Cursor deve:
   - Ler a estrutura do repositório (definido em `REPOSITORY_PATH`)
   - Usar `scanner/SCANNER_SYSTEM.md` como prompt do sistema
   - Gerar Markdown estruturado e salvar em `scanner/OUTPUT.md`
   - **Criar automaticamente** `analyzer/ANALYZER_HUMAN.md`

### 2. Analyzer Agent

**Arquivos**:
- Prompt do sistema: `analyzer/ANALYZER_SYSTEM.md`
- Instruções: `analyzer/ANALYZER_HUMAN.md` (criado automaticamente pelo Scanner)
- Output: `analyzer/OUTPUT.md` (Markdown estruturado)

**O que faz**:
- Analisa código do repositório
- Identifica padrões consistentes (Do: Good Patterns)
- Identifica anti-padrões (Don't: Bad Patterns)
- Documenta convenções (nomenclatura, estrutura, testes)
- Analisa arquitetura e estabilidade
- Identifica dívida técnica

**Como executar**:
1. Abra `analyzer/ANALYZER_HUMAN.md` no Cursor (criado automaticamente)
2. Siga as instruções contidas nele
3. O agente do Cursor deve:
   - Ler `scanner/OUTPUT.md` para contexto
   - Ler código do repositório
   - Usar `analyzer/ANALYZER_SYSTEM.md` como prompt do sistema
   - Gerar Markdown estruturado e salvar em `analyzer/OUTPUT.md`
   - **Criar automaticamente** `draft/DRAFT_HUMAN.md`

### 3. Draft Agent

**Arquivos**:
- Prompt do sistema: `draft/DRAFT_SYSTEM.md`
- Instruções: `draft/DRAFT_HUMAN.md` (criado automaticamente pelo Analyzer)
- Output: `draft/OUTPUT.md` (contém AGENTS.md completo diretamente em Markdown)

**O que faz**:
- Gera um AGENTS.md completo (3000-5000 palavras)
- Combina informações do Scanner e Analyzer
- Cria as 8 seções obrigatórias:
  1. Quick Start & File Structure
  2. Do: Good Patterns
  3. Don't: Anti-Patterns
  4. Commands
  5. Conventions
  6. PR Checklist
  7. When Stuck
  8. Safety & Permissions
- Usa código real do repositório (sem alucinações)
- Se houver AGENTS.md existente, atualiza incrementalmente

**Como executar**:
1. Abra `draft/DRAFT_HUMAN.md` no Cursor (criado automaticamente)
2. Siga as instruções contidas nele
3. O agente do Cursor deve:
   - Ler `scanner/OUTPUT.md` e `analyzer/OUTPUT.md`
   - Ler AGENTS.md existente (se houver) para modo incremental
   - Usar `draft/DRAFT_SYSTEM.md` como prompt do sistema
   - Gerar AGENTS.md completo e salvar em `draft/OUTPUT.md` (Markdown direto)
   - **Criar automaticamente** `verify/VERIFY_HUMAN.md`

### 4. Verify Agent

**Arquivos**:
- Prompt do sistema: `verify/VERIFY_SYSTEM.md`
- Instruções: `verify/VERIFY_HUMAN.md` (criado automaticamente pelo Draft)
- Output: `verify/OUTPUT.md` (Markdown estruturado)

**O que faz**:
- Avalia a qualidade do AGENTS.md gerado
- Usa metodologia LLM-as-Judge
- Avalia 3 dimensões (1-10 cada):
  - **Truthfulness** (Veracidade): Arquivos existem? Código é real?
  - **Completeness** (Completude): Todas as seções presentes?
  - **Helpfulness** (Utilidade): É útil para desenvolvedores?
- Identifica issues com severidade (HIGH, MEDIUM, LOW)
- Fornece recomendações

**Como executar**:
1. Abra `verify/VERIFY_HUMAN.md` no Cursor (criado automaticamente)
2. Siga as instruções contidas nele
3. O agente do Cursor deve:
   - Ler `draft/OUTPUT.md` (AGENTS.md completo)
   - Validar referências de arquivos no repositório
   - Usar `verify/VERIFY_SYSTEM.md` como prompt do sistema
   - Gerar Markdown estruturado com scores e issues, salvar em `verify/OUTPUT.md`
   - **Criar automaticamente** `propose/PROPOSE_HUMAN.md`

### 5. Propose Agent

**Arquivos**:
- Prompt do sistema: `propose/PROPOSE_SYSTEM.md`
- Instruções: `propose/PROPOSE_HUMAN.md` (criado automaticamente pelo Verify)
- Output: `propose/OUTPUT.md` (Markdown estruturado)

**O que faz**:
- Analisa gaps na documentação
- Compara o que foi detectado (Analyzer) vs o que foi documentado (Draft)
- Gera recomendações priorizadas:
  - **P0**: Crítico - fazer na próxima iteração
  - **P1**: Importante - fazer em 1-2 iterações
  - **P2**: Nice-to-have - eventualmente
- Identifica padrões emergentes
- Fornece análise de cobertura por seção
- **Cria o AGENTS.md final em OUTPUTS/**

**Como executar**:
1. Abra `propose/PROPOSE_HUMAN.md` no Cursor (criado automaticamente)
2. Siga as instruções contidas nele
3. O agente do Cursor deve:
   - Ler `analyzer/OUTPUT.md`, `verify/OUTPUT.md` e `draft/OUTPUT.md`
   - Identificar gaps e padrões emergentes
   - Usar `propose/PROPOSE_SYSTEM.md` como prompt do sistema
   - Gerar Markdown estruturado com recomendações, salvar em `propose/OUTPUT.md`
   - **Extrair o AGENTS.md do `draft/OUTPUT.md`**
   - **Extrair o nome do projeto do `scanner/OUTPUT.md`**
   - **Criar `OUTPUTS/{project_name}/AGENTS.md` com o conteúdo do draft**
   - **Pipeline completo!**

## Diagrama do Fluxo

```mermaid
graph TD
    Start([Início]) --> Scanner[Scanner Agent]
    Scanner -->|Gera scanner/OUTPUT.md| ScannerOutput[Metadados do Projeto]
    ScannerOutput -->|Cria analyzer/ANALYZER_HUMAN.md| Analyzer[Analyzer Agent]
    Analyzer -->|Gera analyzer/OUTPUT.md| AnalyzerOutput[Padrões e Convenções]
    AnalyzerOutput -->|Cria draft/DRAFT_HUMAN.md| Draft[Draft Agent]
    Draft -->|Gera draft/OUTPUT.md| DraftOutput[AGENTS.md Completo]
    DraftOutput -->|Cria verify/VERIFY_HUMAN.md| Verify[Verify Agent]
    Verify -->|Gera verify/OUTPUT.md| VerifyOutput[Scores e Issues]
    VerifyOutput -->|Cria propose/PROPOSE_HUMAN.md| Propose[Propose Agent]
    Propose -->|Gera propose/OUTPUT.md| ProposeOutput[Recomendações]
    ProposeOutput --> End([Fim])
```

## Como o Agente do Cursor Cria o Próximo HUMAN.md

Cada agente, após completar sua tarefa, deve criar automaticamente o arquivo HUMAN.md do próximo agente. O template para isso está em cada arquivo HUMAN.md na seção "Próximo Passo".

**Exemplo** (do Scanner):
1. Scanner completa análise e salva `scanner/OUTPUT.md`
2. Scanner lê o conteúdo gerado
3. Scanner cria `analyzer/ANALYZER_HUMAN.md` com:
   - Referência ao `scanner/OUTPUT.md` como input
   - Instruções sobre o que o Analyzer deve fazer
   - Referência ao `analyzer/ANALYZER_SYSTEM.md` como prompt
   - Instrução para criar o próximo `draft/DRAFT_HUMAN.md`

## Formato de Outputs

Todos os outputs são gerados em **formato Markdown estruturado** (não JSON), tornando-os mais legíveis e fáceis de editar manualmente:

- **Scanner**: Markdown com seções (Informações Básicas, Arquivos Chave, Dependências, etc.)
- **Analyzer**: Markdown com seções (Visão Geral, Padrões, Anti-Padrões, Convenções, etc.)
- **Draft**: AGENTS.md completo diretamente em Markdown (sem wrapper)
- **Verify**: Markdown com seções (Scores, Pontos Fortes, Issues, Recomendações, etc.)
- **Propose**: Markdown com seções (P0, P1, P2, Análise de Gaps, etc.)

## Pasta OUTPUTS/

Após completar o pipeline, o **Propose Agent** (último agente) cria automaticamente:

```
OUTPUTS/
└── {nome_do_projeto}/
    └── AGENTS.md
```

Onde `{nome_do_projeto}` é extraído do output do Scanner (campo "Nome do Projeto" na seção "Informações Básicas") ou do nome do diretório do repositório.

Este é o **AGENTS.md final** que pode ser usado diretamente no repositório analisado.

## Resultado Final

Após completar todos os 5 agentes, você terá:

- `scanner/OUTPUT.md`: Metadados do projeto (Markdown estruturado)
- `analyzer/OUTPUT.md`: Análise de padrões e convenções (Markdown estruturado)
- `draft/OUTPUT.md`: AGENTS.md completo (Markdown direto)
- `verify/OUTPUT.md`: Avaliação de qualidade com scores (Markdown estruturado)
- `propose/OUTPUT.md`: Recomendações para melhorias futuras (Markdown estruturado)
- `OUTPUTS/{project_name}/AGENTS.md`: **AGENTS.md final pronto para uso**

**Para usar o AGENTS.md gerado**:
1. O arquivo final já está criado automaticamente em `OUTPUTS/{project_name}/AGENTS.md`
2. Copie este arquivo para o repositório como `AGENTS.md`
3. Ou use diretamente do `OUTPUTS/` se preferir manter histórico de versões

## Variável de Contexto: REPOSITORY_PATH

**IMPORTANTE**: Antes de executar qualquer agente, defina o caminho do repositório:

```bash
# Exemplo
REPOSITORY_PATH="/home/rubensmm/projetos/meu-projeto"
```

Ou substitua `REPOSITORY_PATH` nos arquivos HUMAN.md pelo caminho real.

## Dicas

1. **Execute em ordem**: Sempre execute os agentes na ordem (Scanner → Analyzer → Draft → Verify → Propose)
2. **Verifique outputs**: Após cada agente, verifique se o OUTPUT.md foi gerado corretamente
3. **Valide JSON**: Certifique-se de que todos os OUTPUT.md contêm JSON válido
4. **Use exemplos**: Consulte `examples/EXAMPLE_OUTPUT.md` em cada pasta para entender o formato esperado
5. **Modo incremental**: Se o repositório já tiver AGENTS.md, o Draft Agent atualizará incrementalmente

## Troubleshooting

- **Erro ao criar próximo HUMAN.md**: Verifique se o agente anterior completou e gerou o OUTPUT.md
- **JSON inválido**: Verifique se o output segue exatamente o schema especificado no SYSTEM.md
- **Referências de arquivo inválidas**: O Verify Agent detectará isso - corrija no Draft e re-execute
- **Pipeline interrompido**: Você pode continuar de qualquer ponto - apenas certifique-se de ter os inputs necessários

## Próximos Passos

1. Defina `REPOSITORY_PATH` acima
2. Comece pelo Scanner Agent: abra `scanner/SCANNER_HUMAN.md`
3. Siga as instruções e deixe o agente do Cursor criar automaticamente os próximos HUMAN.md
4. Execute cada agente em sequência
5. Use o AGENTS.md gerado no seu repositório!


