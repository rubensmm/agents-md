# Fluxo de Trabalho Detalhado

Este documento explica passo a passo como executar cada agente no pipeline.

## Visão Geral do Fluxo

O pipeline consiste em 5 agentes executados sequencialmente:

1. **Scanner**: Extrai metadados do repositório
2. **Analyzer**: Analisa padrões e convenções no código
3. **Draft**: Gera o AGENTS.md completo
4. **Verify**: Valida a qualidade do AGENTS.md gerado
5. **Propose**: Recomenda melhorias futuras

## Passo 1: Preparação

### 1.1. Defina o Repositório

Antes de começar, defina o caminho do repositório a ser analisado:

```bash
# No ORCHESTRATOR.md, substitua:
REPOSITORY_PATH="/caminho/para/seu/repositorio"
```

### 1.2. Verifique a Estrutura

Certifique-se de que todos os diretórios existem:

```
agents-md/
├── scanner/
├── analyzer/
├── draft/
├── verify/
└── propose/
```

## Passo 2: Scanner Agent

### 2.1. Abra o Arquivo

Abra `scanner/SCANNER_HUMAN.md` no Cursor.

### 2.2. Siga as Instruções

O arquivo contém instruções detalhadas sobre:
- O que o Scanner faz
- Quais inputs são necessários
- Como gerar o output
- Como criar o próximo HUMAN.md

### 2.3. Execute com o Agente do Cursor

1. Use o agente do Cursor para executar as instruções
2. O agente deve:
   - Ler a estrutura do repositório
   - Usar `scanner/SCANNER_SYSTEM.md` como prompt do sistema
   - Gerar JSON e salvar em `scanner/OUTPUT.md`
   - Criar `analyzer/ANALYZER_HUMAN.md` automaticamente

### 2.4. Valide o Output

Verifique se `scanner/OUTPUT.md` contém:
- JSON válido
- Campo `metadata` completo
- Lista de `key_files`
- `git_patterns` detectados
- `commands` extraídos

## Passo 3: Analyzer Agent

### 3.1. Abra o Arquivo Criado Automaticamente

Abra `analyzer/ANALYZER_HUMAN.md` (criado pelo Scanner).

### 3.2. Siga as Instruções

O arquivo contém:
- Referência ao `scanner/OUTPUT.md`
- Instruções sobre análise de código
- Como criar o próximo `draft/DRAFT_HUMAN.md`

### 3.3. Execute com o Agente do Cursor

1. O agente deve:
   - Ler `scanner/OUTPUT.md` para contexto
   - Ler arquivos de código do repositório
   - Usar `analyzer/ANALYZER_SYSTEM.md` como prompt
   - Gerar JSON e salvar em `analyzer/OUTPUT.md`
   - Criar `draft/DRAFT_HUMAN.md` automaticamente

### 3.4. Valide o Output

Verifique se `analyzer/OUTPUT.md` contém:
- Campo `overview`
- Lista de `patterns` (Do: Good Patterns)
- Lista de `anti_patterns` (Don't: Bad Patterns)
- `conventions` detalhadas
- `architecture` analysis
- `stability` assessment

## Passo 4: Draft Agent

### 4.1. Abra o Arquivo Criado Automaticamente

Abra `draft/DRAFT_HUMAN.md` (criado pelo Analyzer).

### 4.2. Siga as Instruções

O arquivo contém:
- Referências aos outputs do Scanner e Analyzer
- Instruções para gerar AGENTS.md completo
- Como criar o próximo `verify/VERIFY_HUMAN.md`

### 4.3. Execute com o Agente do Cursor

1. O agente deve:
   - Ler `scanner/OUTPUT.md` e `analyzer/OUTPUT.md`
   - Ler AGENTS.md existente (se houver) para modo incremental
   - Usar `draft/DRAFT_SYSTEM.md` como prompt
   - Gerar AGENTS.md completo (3000-5000 palavras)
   - Salvar em `draft/OUTPUT.md` (JSON com `markdown_content`)
   - Criar `verify/VERIFY_HUMAN.md` automaticamente

### 4.4. Valide o Output

Verifique se `draft/OUTPUT.md` contém:
- Campo `markdown_content` com AGENTS.md completo
- Todas as 8 seções presentes
- `word_count` >= 3000
- `file_references_valid: true`

## Passo 5: Verify Agent

### 5.1. Abra o Arquivo Criado Automaticamente

Abra `verify/VERIFY_HUMAN.md` (criado pelo Draft).

### 5.2. Siga as Instruções

O arquivo contém:
- Referência ao `draft/OUTPUT.md`
- Instruções para validar o AGENTS.md
- Como criar o próximo `propose/PROPOSE_HUMAN.md`

### 5.3. Execute com o Agente do Cursor

1. O agente deve:
   - Ler `draft/OUTPUT.md` e extrair `markdown_content`
   - Validar referências de arquivos no repositório
   - Usar `verify/VERIFY_SYSTEM.md` como prompt
   - Avaliar nas 3 dimensões (Truthfulness, Completeness, Helpfulness)
   - Gerar JSON com scores e issues
   - Salvar em `verify/OUTPUT.md`
   - Criar `propose/PROPOSE_HUMAN.md` automaticamente

### 5.4. Valide o Output

Verifique se `verify/OUTPUT.md` contém:
- `truthfulness_score` (1-10)
- `completeness_score` (1-10)
- `helpfulness_score` (1-10)
- Lista de `issues` com severidade
- `recommendations`

## Passo 6: Propose Agent

### 6.1. Abra o Arquivo Criado Automaticamente

Abra `propose/PROPOSE_HUMAN.md` (criado pelo Verify).

### 6.2. Siga as Instruções

O arquivo contém:
- Referências a todos os outputs anteriores
- Instruções para identificar gaps
- Este é o último agente

### 6.3. Execute com o Agente do Cursor

1. O agente deve:
   - Ler `analyzer/OUTPUT.md`, `verify/OUTPUT.md` e `draft/OUTPUT.md`
   - Identificar gaps e padrões emergentes
   - Usar `propose/PROPOSE_SYSTEM.md` como prompt
   - Gerar recomendações priorizadas (P0, P1, P2)
   - Salvar em `propose/OUTPUT.md`

### 6.4. Valide o Output

Verifique se `propose/OUTPUT.md` contém:
- `p0_items`: Recomendações críticas
- `p1_items`: Recomendações importantes
- `p2_items`: Recomendações nice-to-have
- `gap_analysis` detalhado
- `next_iteration_focus`

## Passo 7: Usar o AGENTS.md Gerado

### 7.1. Extrair o AGENTS.md

1. Abra `draft/OUTPUT.md`
2. Extraia o campo `markdown_content`
3. Salve como `AGENTS.md` no repositório

### 7.2. Revisar Recomendações

1. Abra `propose/OUTPUT.md`
2. Revise as recomendações P0
3. Implemente melhorias conforme necessário

## Dicas e Boas Práticas

1. **Execute em ordem**: Não pule etapas
2. **Valide cada output**: Certifique-se de que o JSON é válido
3. **Use exemplos**: Consulte `*/examples/EXAMPLE_OUTPUT.md` se tiver dúvidas
4. **Modo incremental**: Se o repositório já tiver AGENTS.md, o Draft atualizará incrementalmente
5. **Re-execute se necessário**: Se encontrar problemas, você pode re-executar qualquer agente

## Troubleshooting

### Erro: "Arquivo HUMAN.md não encontrado"

- Verifique se o agente anterior completou
- Verifique se o OUTPUT.md foi gerado
- Crie manualmente o HUMAN.md se necessário

### Erro: "JSON inválido"

- Verifique se o output segue o schema do SYSTEM.md
- Use um validador JSON online
- Compare com o exemplo em `examples/EXAMPLE_OUTPUT.md`

### Erro: "Referências de arquivo inválidas"

- O Verify Agent detectará isso
- Corrija no Draft e re-execute
- Ou corrija manualmente no AGENTS.md gerado

### Pipeline Interrompido

- Você pode continuar de qualquer ponto
- Certifique-se de ter os inputs necessários
- Re-execute o agente que falhou

## Próximos Passos

Após completar o pipeline:

1. Use o AGENTS.md gerado no repositório
2. Revise as recomendações do Propose Agent
3. Implemente melhorias P0
4. Re-execute o pipeline periodicamente para manter atualizado


