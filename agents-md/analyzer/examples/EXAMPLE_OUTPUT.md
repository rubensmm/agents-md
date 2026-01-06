# Análise de Padrões e Convenções

## Visão Geral

Well-structured Python project using modern patterns. The codebase follows a modular architecture with clear separation of concerns. Dependency injection is consistently used, making the code testable and maintainable.

## Padrões (Do: Good Patterns)

### 1. Dependency Injection via Constructor

**Descrição**: Services receive dependencies through constructors, making them testable and decoupled

**Onde é usado**: 
- `src/services/user_service.py`
- `src/services/auth_service.py`

**Exemplo**:
```python
class UserService:
    def __init__(self, db: Database, cache: Redis):
        self._db = db
        self._cache = cache
```

**Por que é bom**: Makes code more testable and decoupled

**Frequência**: common

## Anti-Padrões (Don't: Anti-Patterns)

### 1. Hardcoded Secrets

**Descrição**: Never hardcode API keys or secrets in source code

**Onde foi encontrado**: 
- Nenhum arquivo encontrado (projeto não tem este problema)

**Exemplo do problema**:
```python
API_KEY = "sk-1234567890"
```

**Abordagem melhor**:
```python
API_KEY = os.getenv("API_KEY")
```

**Por que é problemático**: Security risk - secrets should be in environment variables

## Convenções

### Nomenclatura

- **Funções**: snake_case
- **Classes**: PascalCase
- **Variáveis**: snake_case
- **Constantes**: UPPER_SNAKE_CASE
- **Arquivos**: snake_case
- **Consistência**: alta

### Estrutura

- **Organização**: by_feature
- **Localização de Testes**: separate_folder
- **Localização de Config**: root
- **Estilo de Imports**: absolute

### Tratamento de Erros

- **Padrão**: try_except
- **Logging em Erros**: sim
- **Exceções Customizadas**: não
- **Propagação de Erros**: raise

### Testes

- **Framework**: pytest
- **Estilo**: unit
- **Cobertura Alvo**: 80%
- **Uso de Fixtures**: extensive
- **Abordagem de Mocking**: patch

## Arquitetura

- **Tipo de Arquitetura**: modular
- **Camadas**: presentation, business, data
- **Direção de Dependências**: inward
- **Abstrações Chave**: UserService, Database, Cache

## Estabilidade

### Módulos Estáveis

- `src/core/` - Core business logic, well-tested

### Módulos em Evolução

- `src/features/` - New features being added

### Dívida Técnica

- TODO: Refactor legacy authentication module (src/auth/legacy.py:45) - prioridade: medium

## Comandos Identificados

- `pytest` - Run tests (categoria: test)
- `black .` - Format code (categoria: format)

## Resumo

Projeto bem estruturado com arquitetura modular. Padrões consistentes de dependency injection. Código testável e manutenível. Alguma dívida técnica menor identificada.
