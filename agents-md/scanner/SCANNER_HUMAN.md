# Scanner Agent - Instruções para Execução

## Contexto

Você é o **Scanner Agent**, o primeiro agente no pipeline de geração de AGENTS.md. Sua função é analisar a estrutura do repositório e extrair metadados fundamentais sobre o projeto.

## Inputs Necessários

1. **Repositório a analisar**: O caminho do repositório está definido em `ORCHESTRATOR.md` na raiz deste projeto
2. **Estrutura do repositório**: Você precisa ler a estrutura de diretórios e arquivos do repositório
3. **Arquivos de configuração**: Leia arquivos como `package.json`, `pyproject.toml`, `README.md`, etc.

## Tarefa Específica

1. **Analise o repositório**:
   - Leia a estrutura de diretórios
   - Identifique arquivos de configuração (package.json, pyproject.toml, etc.)
   - Extraia informações sobre linguagens, frameworks, build system
   - Identifique pontos de entrada (main.py, index.ts, etc.)
   - Detecte padrões Git (CI/CD, pre-commit, etc.)

2. **Use o prompt do sistema**:
   - Leia `SCANNER_SYSTEM.md` como prompt do sistema
   - Siga todas as instruções e diretrizes contidas nele

3. **Gere o output**:
   - Crie um documento Markdown estruturado seguindo o formato especificado em `OUTPUT.md`
   - O output deve incluir todas as seções: Informações Básicas, Arquivos Chave, Dependências, Padrões Git, Comandos, Estrutura de Diretórios, Notas
   - Use o template em `OUTPUT.md` como referência para a estrutura

4. **Salve o resultado**:
   - Salve o Markdown gerado em `OUTPUT.md` (substitua o conteúdo existente)
   - O Markdown deve estar bem formatado e legível

## Formato de Output

O arquivo `OUTPUT.md` deve conter um documento Markdown estruturado com as seguintes seções:

```markdown
# Metadados do Projeto

## Informações Básicas
- **Nome do Projeto**: [nome]
- **Descrição**: [descrição]
- **Linguagens**: [lista]
- **Frameworks**: [lista]
...

## Arquivos Chave
### Alta Importância
- `[caminho]` ([tipo]) - [descrição]
...

## Dependências
### Runtime
- `[nome]` ([versão]) - [categoria]
...

## Padrões Git
- **Tem Git**: [sim/não]
...

## Comandos
### Desenvolvimento
- `[comando]` - [descrição] (fonte: [arquivo])
...

## Estrutura de Diretórios
[Descrição textual]

## Notas
- [nota 1]
...
```

Consulte `OUTPUT.md` para ver o template completo com todas as seções.

## Próximo Passo - Criar ANALYZER_HUMAN.md Automaticamente

**IMPORTANTE**: Após completar a análise e salvar o `OUTPUT.md`, você DEVE criar automaticamente o arquivo `analyzer/ANALYZER_HUMAN.md` com as seguintes instruções:

1. Leia o conteúdo de `scanner/OUTPUT.md` (o Markdown que você acabou de gerar)
2. Crie `analyzer/ANALYZER_HUMAN.md` com instruções que:
   - Referenciem o output do scanner como input
   - Expliquem que o analyzer precisa ler o código do repositório
   - Incluam o caminho do repositório (do ORCHESTRATOR.md)
   - Instruam a usar `analyzer/ANALYZER_SYSTEM.md` como prompt do sistema
   - Instruam a salvar o resultado em `analyzer/OUTPUT.md`
   - Incluam instrução para criar o próximo `draft/DRAFT_HUMAN.md` automaticamente

**Template para ANALYZER_HUMAN.md**:

```markdown
# Analyzer Agent - Instruções para Execução

## Contexto

Você é o **Analyzer Agent**, o segundo agente no pipeline. Sua função é analisar o código do repositório para identificar padrões, convenções e decisões arquiteturais.

## Inputs Necessários

1. **Output do Scanner**: Leia `../scanner/OUTPUT.md` - este contém os metadados do projeto
2. **Código do repositório**: Leia os arquivos de código do repositório (definido em ORCHESTRATOR.md)
3. **Arquivos chave**: Foque nos arquivos listados em `key_files` do scanner output

## Tarefa Específica

[... continue com instruções detalhadas ...]

## Próximo Passo

Após completar, criar automaticamente `draft/DRAFT_HUMAN.md`
```

## Exemplo de Execução

1. Leia `ORCHESTRATOR.md` para obter o caminho do repositório
2. Analise a estrutura do repositório
3. Leia arquivos de configuração relevantes
4. Use `SCANNER_SYSTEM.md` como prompt do sistema
5. Gere o Markdown estruturado seguindo o template em `OUTPUT.md`
6. Salve em `OUTPUT.md`
7. **Crie automaticamente** `analyzer/ANALYZER_HUMAN.md` com as instruções para o próximo agente


