# Estratégia de Cache

Este documento explica a estratégia de cache para o sistema de agentes.

## Visão Geral

O cache é usado para:
- Evitar re-análise desnecessária
- Acelerar execuções subsequentes
- Manter histórico de execuções

## Estrutura de Cache

```
cache/
├── scanner/
│   └── {repo_hash}.json
├── analyzer/
│   └── {repo_hash}.json
├── draft/
│   └── {repo_hash}.json
├── verify/
│   └── {repo_hash}.json
└── propose/
    └── {repo_hash}.json
```

## Quando Usar Cache

### Cache por Agente

Cada agente pode usar cache baseado em:
- **Scanner**: Hash da estrutura do repositório
- **Analyzer**: Hash do código analisado + output do Scanner
- **Draft**: Hash dos inputs (Scanner + Analyzer + AGENTS.md existente)
- **Verify**: Hash do Draft output
- **Propose**: Hash de todos os outputs anteriores

### Invalidação de Cache

O cache deve ser invalidado quando:
- Estrutura do repositório muda (Scanner)
- Código relevante muda (Analyzer)
- AGENTS.md existente muda (Draft)
- Outputs anteriores mudam (Verify, Propose)

## Implementação Manual

Como este é um sistema não-programático, o cache é gerenciado manualmente:

1. **Antes de executar um agente**:
   - Verifique se existe cache válido
   - Se sim, use o cache
   - Se não, execute o agente

2. **Após executar um agente**:
   - Salve o output no cache
   - Use hash do repositório como nome do arquivo

## Hash do Repositório

Para gerar um hash único do repositório:

```bash
# Exemplo usando estrutura de diretórios
find /path/to/repo -type f -name "*.py" -o -name "*.ts" -o -name "*.js" | \
  sort | sha256sum | cut -d' ' -f1
```

Ou use uma combinação de:
- Nome do repositório
- Última modificação de arquivos chave
- Estrutura de diretórios

## Estratégia por Agente

### Scanner

**Cache quando**: Estrutura do repositório não mudou
**Invalidar quando**: Arquivos de configuração mudaram (package.json, pyproject.toml, etc.)

### Analyzer

**Cache quando**: Código analisado não mudou E output do Scanner não mudou
**Invalidar quando**: Arquivos de código mudaram OU Scanner output mudou

### Draft

**Cache quando**: Inputs não mudaram (Scanner + Analyzer + AGENTS.md)
**Invalidar quando**: Qualquer input mudou

### Verify

**Cache quando**: Draft output não mudou
**Invalidar quando**: Draft output mudou

### Propose

**Cache quando**: Todos os outputs anteriores não mudaram
**Invalidar quando**: Qualquer output anterior mudou

## Boas Práticas

1. **Use cache para desenvolvimento**: Acelera iterações
2. **Desabilite cache para produção**: Garante análise fresca
3. **Limpe cache periodicamente**: Evita acúmulo de arquivos
4. **Documente decisões de cache**: Anote quando e por que invalidou

## Limpeza de Cache

Para limpar o cache:

```bash
# Limpar cache de um agente específico
rm -rf cache/scanner/*

# Limpar todo o cache
rm -rf cache/*/*
```

## Histórico de Sessões

A pasta `sessions/` pode ser usada para:
- Armazenar execuções completas do pipeline
- Manter histórico de AGENTS.md gerados
- Comparar versões diferentes

Estrutura sugerida:

```
sessions/
└── {timestamp}-{repo_name}/
    ├── scanner_output.json
    ├── analyzer_output.json
    ├── draft_output.json
    ├── verify_output.json
    ├── propose_output.json
    └── agents_md.md
```

## Notas

- O cache é opcional - o sistema funciona sem ele
- Cache manual requer disciplina para manter atualizado
- Para automação completa, considere implementar cache programático no futuro


