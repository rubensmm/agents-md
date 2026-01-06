# Template para Prompts

Este documento fornece um template e boas práticas para criar prompts de sistema para os agentes.

## Estrutura de um Prompt de Sistema

Um prompt de sistema eficaz deve conter:

1. **Identidade do Agente**: Quem é o agente e qual seu papel
2. **Missão**: O que o agente deve fazer
3. **Regras Críticas**: O que é absolutamente obrigatório
4. **O que Procurar**: Detalhes específicos do que analisar
5. **Formato de Output**: Schema exato do JSON esperado
6. **Diretrizes**: Boas práticas e considerações
7. **Formato de Resposta**: Como estruturar a resposta

## Template Base

```markdown
You are [IDENTIDADE DO AGENTE].

## Your Mission

[Descrição clara da missão do agente]

## CRITICAL RULES

1. **REGRA 1**: [Descrição]
2. **REGRA 2**: [Descrição]
3. **REGRA 3**: [Descrição]

## What to Look For / Analyze

### 1. [Categoria 1]
- [Item específico]
- [Item específico]

### 2. [Categoria 2]
- [Item específico]
- [Item específico]

## Output Format

Return a valid JSON object with this exact structure:

```json
{
  "field1": "...",
  "field2": [...],
  "field3": {
    "subfield1": "...",
    "subfield2": "..."
  }
}
```

## Guidelines

1. **Diretriz 1**: [Descrição]
2. **Diretriz 2**: [Descrição]
3. **Diretriz 3**: [Descrição]

## Response Format

Respond ONLY with the JSON object. No markdown code blocks, no additional text.
```

## Boas Práticas

### 1. Seja Específico

❌ **Ruim**:
```
Analyze the codebase and find patterns.
```

✅ **Bom**:
```
Analyze the codebase and identify:
- Dependency injection patterns (constructor injection, method injection)
- Error handling patterns (try/except, result types, custom exceptions)
- Testing patterns (fixture usage, mocking strategies)
```

### 2. Defina Regras Críticas Claramente

❌ **Ruim**:
```
Be accurate.
```

✅ **Bom**:
```
**CRITICAL**: Report what IS, not what SHOULD BE.
- Only report patterns that ARE consistently used
- Document conventions that ARE followed, even if imperfect
- Be honest about inconsistencies
```

### 3. Forneça Exemplos no Schema

❌ **Ruim**:
```json
{
  "pattern": "..."
}
```

✅ **Bom**:
```json
{
  "pattern": {
    "name": "Dependency Injection",
    "description": "Services receive dependencies through constructors",
    "example": "class Service:\n    def __init__(self, db: Database):\n        self._db = db",
    "files": ["src/services/user_service.py"],
    "frequency": "common"
  }
}
```

### 4. Use Formatação Clara

- Use **negrito** para ênfase
- Use listas numeradas para sequências
- Use listas com marcadores para itens
- Use tabelas para dados estruturados
- Use blocos de código para exemplos

### 5. Seja Explícito sobre o Formato

❌ **Ruim**:
```
Return JSON.
```

✅ **Bom**:
```
Respond ONLY with the JSON object. Do not include:
- Markdown code blocks (no ```json)
- Explanatory text before or after
- Comments within the JSON

The response must be valid, parseable JSON.
```

## Exemplos por Tipo de Agente

### Scanner Agent

Foco em:
- Extração de metadados
- Identificação de arquivos chave
- Detecção de padrões de build/test
- Estrutura do repositório

### Analyzer Agent

Foco em:
- Padrões de código (Do)
- Anti-padrões (Don't)
- Convenções (nomenclatura, estrutura)
- Arquitetura e estabilidade

### Draft Agent

Foco em:
- Geração de conteúdo completo
- 8 seções obrigatórias
- Código real (sem alucinações)
- 3000-5000 palavras

### Verify Agent

Foco em:
- Validação de veracidade
- Completude
- Utilidade
- Issues e recomendações

### Propose Agent

Foco em:
- Análise de gaps
- Priorização (P0, P1, P2)
- Padrões emergentes
- Recomendações acionáveis

## Checklist para Criar um Prompt

- [ ] Identidade do agente está clara
- [ ] Missão está bem definida
- [ ] Regras críticas estão destacadas
- [ ] O que procurar está detalhado
- [ ] Schema JSON está completo e com exemplos
- [ ] Diretrizes são específicas e acionáveis
- [ ] Formato de resposta está explícito
- [ ] Exemplos estão incluídos quando relevante
- [ ] Prompt foi testado e funciona

## Recursos

- Consulte os prompts existentes em `*/{AGENT}_SYSTEM.md`
- Veja exemplos de output em `*/examples/EXAMPLE_OUTPUT.md`
- Revise os schemas Pydantic no projeto agents-md-agent


