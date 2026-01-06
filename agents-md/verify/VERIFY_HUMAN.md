# Verify Agent - Instruções para Execução

## Contexto

Você é o **Verify Agent**, o quarto agente no pipeline de geração de AGENTS.md. Sua função é avaliar a qualidade do AGENTS.md gerado pelo Draft Agent, verificando se está completo, preciso e útil.

## Inputs Necessários

1. **Output do Draft**: Leia `../draft/OUTPUT.md` - este é o AGENTS.md completo gerado (já está em Markdown)
2. **Output do Scanner**: Leia `../scanner/OUTPUT.md` para contexto sobre metadados do projeto
3. **Output do Analyzer**: Leia `../analyzer/OUTPUT.md` para contexto sobre padrões e convenções
4. **Repositório**: Valide referências de arquivos em `/home/rubensmm/projetos/ai-agent-service`

## Tarefa Específica

1. **Leia os outputs anteriores**:
   - Abra `../draft/OUTPUT.md` e leia o AGENTS.md completo (já está em Markdown)
   - Abra `../scanner/OUTPUT.md` para obter metadados do projeto (em Markdown)
   - Abra `../analyzer/OUTPUT.md` para obter análise de padrões (em Markdown)
   - Use as informações para validar o conteúdo do AGENTS.md gerado

2. **Valide o AGENTS.md gerado**:
   - Verifique se todas as 8 seções obrigatórias estão presentes:
     1. Quick Start & File Structure
     2. Do: Good Patterns
     3. Don't: Anti-Patterns
     4. Commands
     5. Conventions
     6. PR Checklist
     7. When Stuck
     8. Safety & Permissions
   - Verifique se o documento tem pelo menos 3000 palavras
   - Valide se referências de arquivos existem no repositório `/home/rubensmm/projetos/ai-agent-service`
   - Verifique se exemplos de código são reais (não alucinações)
   - Confirme se padrões documentados correspondem aos padrões encontrados no Analyzer
   - Verifique se comandos listados funcionam no projeto

3. **Use o prompt do sistema**:
   - Leia `VERIFY_SYSTEM.md` como prompt do sistema
   - Siga todas as instruções e diretrizes contidas nele
   - Use os critérios de avaliação definidos no sistema

4. **Gere avaliação completa**:
   - Crie scores para cada seção (0-100)
   - Identifique issues (problemas encontrados)
   - Forneça feedback construtivo
   - Sugira melhorias se necessário

5. **Salve o resultado**:
   - Crie um documento Markdown estruturado seguindo o formato especificado em `OUTPUT.md`
   - O output deve incluir todas as seções: Scores, Pontos Fortes, Issues Encontrados, Validações, Notas, Recomendações
   - Use o template em `OUTPUT.md` como referência para a estrutura

## Formato de Output

O arquivo `OUTPUT.md` deve conter um documento Markdown estruturado com as seguintes seções:

```markdown
# Avaliação do AGENTS.md

## Scores
### Score Geral
**Score**: 85

### Scores por Seção
- **Quick Start**: 90
- **Good Patterns**: 85
- **Anti-Patterns**: 80
...

## Pontos Fortes
- [ponto forte 1]
- [ponto forte 2]

## Issues Encontrados
### Alta Severidade
- **Seção**: [nome]
- **Descrição**: [descrição]
- **Sugestão**: [sugestão]

## Validações
- **Referências de Arquivos Válidas**: sim
- **Contagem de Palavras**: 4500
- **Todas as Seções Presentes**: sim
```

Consulte `OUTPUT.md` para ver o template completo com todas as seções.

## Critérios de Avaliação

### Quick Start & File Structure
- ✅ Tem descrição clara do projeto
- ✅ Lista stack tecnológica completa
- ✅ Mostra estrutura de arquivos (simplificada)
- ✅ Tem comandos de instalação e execução
- ✅ Identifica pontos de entrada do código

### Do: Good Patterns
- ✅ Documenta 3-5 padrões principais
- ✅ Cada padrão tem descrição, por quê, onde, exemplo de código real
- ✅ Exemplos de código são copiados do repositório (não inventados)
- ✅ Padrões correspondem aos encontrados no Analyzer

### Don't: Anti-Patterns
- ✅ Documenta 2-3 anti-padrões ou indica "None identified"
- ✅ Cada anti-padrão tem descrição, por quê, onde encontrado, exemplo ruim, abordagem melhor
- ✅ Anti-padrões correspondem aos encontrados no Analyzer

### Commands
- ✅ Lista comandos reais que funcionam no projeto
- ✅ Comandos estão organizados por categoria
- ✅ Comandos têm descrições claras
- ✅ Comandos foram validados (existem no projeto)

### Conventions
- ✅ Documenta convenções de nomenclatura
- ✅ Documenta estrutura de diretórios
- ✅ Documenta estilo de imports
- ✅ Documenta tratamento de erros
- ✅ Documenta type hints e docstrings
- ✅ Convenções correspondem às encontradas no Analyzer

### PR Checklist
- ✅ Lista verificações automatizadas
- ✅ Lista critérios de code review
- ✅ Lista requisitos de testes
- ✅ Lista requisitos de documentação
- ✅ Lista práticas Git

### When Stuck
- ✅ Tem perguntas frequentes com respostas específicas
- ✅ Indica onde procurar quando confuso
- ✅ Tem dicas de debugging
- ✅ Tem escape hatches (formas de prosseguir)

### Safety & Permissions
- ✅ Define mudanças seguras (autônomas)
- ✅ Define mudanças que requerem revisão
- ✅ Define mudanças que nunca fazer sem discussão
- ✅ Identifica áreas sensíveis
- ✅ Tem checklist de segurança

## Validações Específicas

1. **Referências de Arquivos**: 
   - Todas as referências de arquivos (ex: `app/main.py`, `app/api/v1/agents.py`) devem existir no repositório `/home/rubensmm/projetos/ai-agent-service`
   - Se uma referência não existir, marque como issue de severidade "high"

2. **Exemplos de Código**:
   - Todos os exemplos de código devem ser reais (copiados do repositório)
   - Se encontrar código que parece inventado, marque como issue de severidade "high"

3. **Comandos**:
   - Todos os comandos listados devem existir no projeto (verificar em pyproject.toml, README.md, etc.)
   - Se um comando não existir ou estiver incorreto, marque como issue de severidade "medium"

4. **Padrões e Anti-Padrões**:
   - Padrões documentados devem corresponder aos encontrados no Analyzer
   - Se faltar um padrão importante do Analyzer, marque como issue de severidade "medium"
   - Se houver padrão documentado que não está no Analyzer, verifique se é válido antes de marcar como issue

5. **Completude**:
   - Documento deve ter pelo menos 3000 palavras
   - Todas as 8 seções devem estar presentes e não vazias
   - Cada seção deve ter conteúdo substancial (200-800 palavras)

## Próximo Passo - Criar PROPOSE_HUMAN.md Automaticamente

**IMPORTANTE**: Após completar a avaliação e salvar o `OUTPUT.md`, você DEVE criar automaticamente o arquivo `../propose/PROPOSE_HUMAN.md` com as seguintes instruções:

1. Leia o conteúdo de:
   - `../scanner/OUTPUT.md` (metadados do projeto)
   - `../analyzer/OUTPUT.md` (análise de padrões)
   - `../draft/OUTPUT.md` (AGENTS.md gerado - extrair `markdown_content`)
   - `../verify/OUTPUT.md` (avaliação - extrair scores e issues)

2. Crie `../propose/PROPOSE_HUMAN.md` com instruções que:
   - Referenciem o output do Verify como input
   - Expliquem que o propose precisa gerar melhorias baseadas nos issues encontrados
   - Incluam o caminho do repositório (`/home/rubensmm/projetos/ai-agent-service`)
   - Instruam a usar `../propose/PROPOSE_SYSTEM.md` como prompt do sistema
   - Instruam a salvar o resultado em `../propose/OUTPUT.md` (JSON com versão melhorada do AGENTS.md)
   - Incluam instrução para criar o próximo arquivo se necessário (ou indicar que é o último passo)

**Template para PROPOSE_HUMAN.md**:

```markdown
# Propose Agent - Instruções para Execução

## Contexto

Você é o **Propose Agent**, o quinto agente no pipeline. Sua função é gerar uma versão melhorada do AGENTS.md baseada nos issues encontrados pelo Verify Agent.

## Inputs Necessários

1. **Output do Draft**: Leia `../draft/OUTPUT.md` e extraia o campo `markdown_content`
2. **Output do Verify**: Leia `../verify/OUTPUT.md` para obter scores e issues
3. **Output do Scanner**: Leia `../scanner/OUTPUT.md` para contexto
4. **Output do Analyzer**: Leia `../analyzer/OUTPUT.md` para contexto
5. **Repositório**: Use `/home/rubensmm/projetos/ai-agent-service` para validar e melhorar

## Tarefa Específica

[... continue com instruções detalhadas ...]

## Próximo Passo

Este é o último passo do pipeline. Após gerar a versão melhorada, o processo está completo.
```

## Exemplo de Execução

1. Leia `../draft/OUTPUT.md` (AGENTS.md completo)
2. Leia `../scanner/OUTPUT.md` para contexto do projeto
3. Leia `../analyzer/OUTPUT.md` para validar padrões
4. Valide referências de arquivos no repositório `/home/rubensmm/projetos/ai-agent-service`
5. Use `VERIFY_SYSTEM.md` como prompt do sistema
6. Avalie cada seção do AGENTS.md gerado
7. Gere scores e identifique issues
8. Salve em `OUTPUT.md` como Markdown estruturado com scores e issues
9. **Crie automaticamente** `../propose/PROPOSE_HUMAN.md` com as instruções para o próximo agente

## Caminho do Repositório

O repositório a ser validado está em:
```
/home/rubensmm/projetos/ai-agent-service
```

Use este caminho para validar referências de arquivos e verificar se exemplos de código são reais.

