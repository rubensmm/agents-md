# Metadados do Projeto

## Informações Básicas

- **Nome do Projeto**: my-awesome-app
- **Descrição**: A Python web application built with FastAPI
- **Linguagens**: Python
- **Frameworks**: FastAPI
- **Build System**: pip
- **Package Manager**: pip
- **Test Framework**: pytest
- **Fase de Desenvolvimento**: active

## Arquivos Chave

### Alta Importância

- `pyproject.toml` (config) - Project configuration and dependencies
- `src/main.py` (source) - Application entry point
- `README.md` (docs) - Project documentation

## Dependências

### Runtime

- `fastapi` (>=0.100.0) - runtime

### Test

- `pytest` (>=7.0.0) - test

## Padrões Git

- **Tem Git**: sim
- **Branch Padrão**: main
- **GitHub Actions**: sim
- **GitLab CI**: não
- **Pre-commit Hooks**: não
- **Arquivos Protegidos**: []

## Comandos

### Desenvolvimento

- `uvicorn src.main:app --reload` - Start development server (fonte: README.md)

### Teste

- `pytest` - Run tests (fonte: pyproject.toml)

## Estrutura de Diretórios

Projeto Python com estrutura simples: src/ (código principal), tests/ (testes), pyproject.toml (configuração)

## Notas

- Projeto em desenvolvimento ativo
- Usa FastAPI como framework web
- Testes com pytest
