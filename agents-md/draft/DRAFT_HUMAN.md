# Draft Agent - Instruções para Execução

## Contexto

Você é o **Draft Agent**, o terceiro agente no pipeline de geração de AGENTS.md. Sua função é gerar um AGENTS.md completo baseado nos metadados do Scanner e na análise do Analyzer.

## Inputs Necessários

1. **Output do Scanner**: Leia `../scanner/OUTPUT.md` - este contém os metadados do projeto extraídos pelo Scanner
2. **Output do Analyzer**: Leia `../analyzer/OUTPUT.md` - este contém a análise de padrões, convenções e arquitetura
3. **AGENTS.md existente**: Se houver um AGENTS.md no repositório `/home/rubensmm/projetos/ai-agent-service`, leia para modo incremental

## Tarefa Específica

1. **Leia os outputs anteriores**:
   - Abra `../scanner/OUTPUT.md` e leia o Markdown estruturado
   - Abra `../analyzer/OUTPUT.md` e leia o Markdown estruturado
   - Use as informações de ambos para entender completamente o projeto

2. **Leia o AGENTS.md existente (se houver)**:
   - Verifique se existe `/home/rubensmm/projetos/ai-agent-service/AGENTS.md`
   - Se existir, leia o conteúdo completo para modo incremental
   - Se não existir, você está criando um novo documento

3. **Use o prompt do sistema**:
   - Leia `DRAFT_SYSTEM.md` como prompt do sistema
   - Siga todas as instruções e diretrizes contidas nele
   - **CRÍTICO**: Se houver AGENTS.md existente, use modo INCREMENTAL (preserve estrutura, estilo e conteúdo manual)

4. **Gere o AGENTS.md completo**:
   - Crie um documento markdown completo com EXATAMENTE 8 seções:
     1. Quick Start & File Structure
     2. Do: Good Patterns
     3. Don't: Anti-Patterns
     4. Commands
     5. Conventions
     6. PR Checklist
     7. When Stuck
     8. Safety & Permissions
   - O documento deve ter 3000-5000 palavras (mínimo)
   - Use código REAL do repositório (sem alucinações)
   - Use informações do Scanner e Analyzer

5. **Salve o resultado**:
   - Salve o AGENTS.md completo diretamente em `OUTPUT.md` (substitua o conteúdo existente)
   - O arquivo deve conter apenas o Markdown do AGENTS.md, sem wrapper JSON
   - O Markdown deve estar bem formatado e legível

## Formato de Output

O arquivo `OUTPUT.md` deve conter o AGENTS.md completo em formato Markdown, sem wrapper JSON:

```markdown
# AGENTS.md - [Nome do Projeto]

> [Descrição do projeto]

---

## 1. Quick Start & File Structure
[Conteúdo completo da seção]

## 2. Do: Good Patterns
[Conteúdo completo da seção]

## 3. Don't: Anti-Patterns
[Conteúdo completo da seção]

## 4. Commands
[Conteúdo completo da seção]

## 5. Conventions
[Conteúdo completo da seção]

## 6. PR Checklist
[Conteúdo completo da seção]

## 7. When Stuck
[Conteúdo completo da seção]

## 8. Safety & Permissions
[Conteúdo completo da seção]
```

**IMPORTANTE**: O arquivo deve conter o AGENTS.md completo diretamente em Markdown, com todas as 8 seções obrigatórias.

## Próximo Passo - Criar VERIFY_HUMAN.md Automaticamente

**IMPORTANTE**: Após completar a geração do AGENTS.md e salvar o `OUTPUT.md`, você DEVE criar automaticamente o arquivo `../verify/VERIFY_HUMAN.md` com as seguintes instruções:

1. Leia o conteúdo de:
   - `../scanner/OUTPUT.md` (metadados do projeto)
   - `../analyzer/OUTPUT.md` (análise de padrões)
   - `draft/OUTPUT.md` (AGENTS.md gerado - já está em Markdown)

2. Crie `../verify/VERIFY_HUMAN.md` com instruções que:
   - Referenciem o output do Draft como input
   - Expliquem que o verify precisa validar a qualidade do AGENTS.md gerado
   - Incluam o caminho do repositório (`/home/rubensmm/projetos/ai-agent-service`)
   - Instruam a usar `../verify/VERIFY_SYSTEM.md` como prompt do sistema
   - Instruam a salvar o resultado em `../verify/OUTPUT.md` (Markdown estruturado com scores e issues)
   - Incluam instrução para criar o próximo `../propose/PROPOSE_HUMAN.md` automaticamente

**Template para VERIFY_HUMAN.md**:

```markdown
# Verify Agent - Instruções para Execução

## Contexto

Você é o **Verify Agent**, o quarto agente no pipeline. Sua função é avaliar a qualidade do AGENTS.md gerado pelo Draft Agent.

## Inputs Necessários

1. **Output do Draft**: Leia `../draft/OUTPUT.md` e extraia o campo `markdown_content`
2. **Output do Scanner**: Leia `../scanner/OUTPUT.md` para contexto
3. **Output do Analyzer**: Leia `../analyzer/OUTPUT.md` para contexto
4. **Repositório**: Valide referências de arquivos em `/home/rubensmm/projetos/ai-agent-service`

## Tarefa Específica

[... continue com instruções detalhadas ...]

## Próximo Passo

Após completar, criar automaticamente `../propose/PROPOSE_HUMAN.md`
```

## Exemplo de Execução

1. Leia `../scanner/OUTPUT.md` para obter metadados do projeto
2. Leia `../analyzer/OUTPUT.md` para obter análise de padrões
3. Leia `/home/rubensmm/projetos/ai-agent-service/AGENTS.md` se existir (modo incremental)
4. Leia código do repositório conforme necessário para exemplos reais
5. Use `DRAFT_SYSTEM.md` como prompt do sistema
6. Gere AGENTS.md completo com 8 seções (3000-5000 palavras)
7. Salve em `OUTPUT.md` como JSON com campo `markdown_content`
8. **Crie automaticamente** `../verify/VERIFY_HUMAN.md` com as instruções para o próximo agente

## Caminho do Repositório

O repositório a ser analisado está em:
```
/home/rubensmm/projetos/ai-agent-service
```

Use este caminho para validar referências de arquivos e ler código real quando necessário para exemplos.

