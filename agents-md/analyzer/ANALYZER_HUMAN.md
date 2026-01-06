# Analyzer Agent - Instruções para Execução

## Contexto

Você é o **Analyzer Agent**, o segundo agente no pipeline de geração de AGENTS.md. Sua função é analisar profundamente o código do repositório para identificar padrões, convenções, decisões arquiteturais e anti-padrões.

## Inputs Necessários

1. **Output do Scanner**: Leia `../scanner/OUTPUT.md` - este contém os metadados do projeto extraídos pelo Scanner
2. **Código do repositório**: Leia os arquivos de código do repositório (o caminho está definido em `ORCHESTRATOR.md` na raiz)
3. **Arquivos chave**: Foque especialmente nos arquivos listados em `key_files` do scanner output
4. **Estrutura do projeto**: Use o `directory_structure` do scanner para entender a organização

## Tarefa Específica

1. **Leia o output do Scanner**:
   - Abra `../scanner/OUTPUT.md` e leia o Markdown estruturado
   - Use as informações da seção "Informações Básicas" para entender o contexto do projeto
   - Use a seção "Arquivos Chave" para priorizar quais arquivos analisar primeiro

2. **Analise o código**:
   - Leia arquivos de código fonte do repositório
   - Identifique padrões consistentes (Do: Good Patterns)
   - Identifique anti-padrões (Don't: Bad Patterns)
   - Documente convenções de nomenclatura, estrutura, tratamento de erros, testes
   - Analise a arquitetura geral
   - Identifique dívida técnica (TODOs, FIXMEs, etc.)

3. **Use o prompt do sistema**:
   - Leia `ANALYZER_SYSTEM.md` como prompt do sistema
   - Siga todas as instruções e diretrizes contidas nele
   - **CRÍTICO**: Reporte o que É, não o que DEVERIA SER

4. **Gere o output**:
   - Crie um documento Markdown estruturado seguindo o formato especificado em `OUTPUT.md`
   - O output deve incluir todas as seções: Visão Geral, Padrões, Anti-Padrões, Convenções, Arquitetura, Estabilidade, Dívida Técnica, Comandos, Resumo
   - Use o template em `OUTPUT.md` como referência para a estrutura

5. **Salve o resultado**:
   - Salve o Markdown gerado em `OUTPUT.md` (substitua o conteúdo existente)
   - O Markdown deve estar bem formatado e legível

## Formato de Output

O arquivo `OUTPUT.md` deve conter um documento Markdown estruturado com as seguintes seções:

```markdown
# Análise de Padrões e Convenções

## Visão Geral
[Descrição geral]

## Padrões (Do: Good Patterns)
### 1. [Nome do Padrão]
**Descrição**: [descrição]
**Onde é usado**: 
- `[arquivo1]`
...
**Exemplo**:
```[linguagem]
[código]
```
**Por que é bom**: [justificativa]
**Frequência**: [always|common|occasional]

## Anti-Padrões (Don't: Anti-Patterns)
...

## Convenções
### Nomenclatura
- **Funções**: [convenção]
...
```

Consulte `OUTPUT.md` para ver o template completo com todas as seções.

## Próximo Passo - Criar DRAFT_HUMAN.md Automaticamente

**IMPORTANTE**: Após completar a análise e salvar o `OUTPUT.md`, você DEVE criar automaticamente o arquivo `draft/DRAFT_HUMAN.md` com as seguintes instruções:

1. Leia o conteúdo de:
   - `../scanner/OUTPUT.md` (metadados do projeto)
   - `analyzer/OUTPUT.md` (análise de padrões - o Markdown que você acabou de gerar)
   - `AGENTS.md` existente no repositório (se houver) para modo incremental

2. Crie `draft/DRAFT_HUMAN.md` com instruções que:
   - Referenciem ambos os outputs (scanner e analyzer) como inputs
   - Expliquem que o draft precisa gerar um AGENTS.md completo com 8 seções
   - Incluam o caminho do repositório (do ORCHESTRATOR.md)
   - Instruam a usar `draft/DRAFT_SYSTEM.md` como prompt do sistema
   - Instruam a salvar o resultado em `draft/OUTPUT.md` (markdown completo)
   - Incluam instrução para criar o próximo `verify/VERIFY_HUMAN.md` automaticamente

**Template para DRAFT_HUMAN.md**:

```markdown
# Draft Agent - Instruções para Execução

## Contexto

Você é o **Draft Agent**, o terceiro agente no pipeline. Sua função é gerar um AGENTS.md completo baseado nos metadados do Scanner e na análise do Analyzer.

## Inputs Necessários

1. **Output do Scanner**: Leia `../scanner/OUTPUT.md`
2. **Output do Analyzer**: Leia `../analyzer/OUTPUT.md`
3. **AGENTS.md existente**: Se houver um AGENTS.md no repositório, leia para modo incremental

## Tarefa Específica

[... continue com instruções detalhadas ...]

## Próximo Passo

Após completar, criar automaticamente `verify/VERIFY_HUMAN.md`
```

## Exemplo de Execução

1. Leia `../scanner/OUTPUT.md` para obter metadados do projeto
2. Leia arquivos de código do repositório (priorize os listados na seção "Arquivos Chave")
3. Analise padrões, convenções e arquitetura
4. Use `ANALYZER_SYSTEM.md` como prompt do sistema
5. Gere o Markdown estruturado seguindo o template em `OUTPUT.md`
6. Salve em `OUTPUT.md`
7. **Crie automaticamente** `draft/DRAFT_HUMAN.md` com as instruções para o próximo agente


