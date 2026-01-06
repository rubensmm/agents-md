# Atalhos e Macros do Cursor

Este documento lista atalhos úteis e macros para trabalhar com o sistema de agentes.

## Atalhos do Cursor

### Navegação

- `Ctrl+P` (ou `Cmd+P` no Mac): Abrir arquivo rapidamente
- `Ctrl+Shift+P` (ou `Cmd+Shift+P`): Comando palette
- `Ctrl+B` (ou `Cmd+B`): Toggle sidebar

### Edição

- `Ctrl+/` (ou `Cmd+/`): Comentar/descomentar linha
- `Alt+Shift+Arrow`: Selecionar múltiplas linhas
- `Ctrl+D` (ou `Cmd+D`): Selecionar próxima ocorrência

### Agentes

- `Ctrl+K`: Abrir chat do agente
- `Ctrl+L`: Abrir chat em nova aba
- `@filename`: Mencionar arquivo no chat
- `@codebase`: Buscar no codebase

## Macros Úteis

### Macro 1: Executar Scanner

```markdown
Execute o Scanner Agent:
1. Leia scanner/SCANNER_HUMAN.md
2. Siga as instruções
3. Use scanner/SCANNER_SYSTEM.md como prompt do sistema
4. Gere JSON e salve em scanner/OUTPUT.md
5. Crie analyzer/ANALYZER_HUMAN.md automaticamente
```

### Macro 2: Validar JSON

```markdown
Valide o JSON em {arquivo}:
1. Verifique se é JSON válido
2. Compare com o schema em {AGENT}_SYSTEM.md
3. Verifique se todos os campos obrigatórios estão presentes
4. Compare com o exemplo em {AGENT}/examples/EXAMPLE_OUTPUT.md
```

### Macro 3: Criar Próximo HUMAN.md

```markdown
Crie o próximo HUMAN.md baseado no output:
1. Leia {AGENT}/OUTPUT.md
2. Crie {NEXT_AGENT}/{NEXT_AGENT}_HUMAN.md
3. Inclua referência ao output anterior
4. Inclua instruções para criar o próximo HUMAN.md
5. Siga o template em {AGENT}/{AGENT}_HUMAN.md seção "Próximo Passo"
```

## Comandos Rápidos

### Verificar Estrutura

```bash
# Verificar se todos os diretórios existem
ls -la scanner/ analyzer/ draft/ verify/ propose/

# Verificar se todos os SYSTEM.md existem
ls -la */{AGENT}_SYSTEM.md

# Verificar se todos os HUMAN.md existem
ls -la */{AGENT}_HUMAN.md
```

### Validar JSON

```bash
# Validar JSON de um agente
python -m json.tool scanner/OUTPUT.md

# Ou usar jq
jq . scanner/OUTPUT.md
```

### Limpar Outputs

```bash
# Limpar todos os outputs (cuidado!)
rm */OUTPUT.md

# Limpar cache
rm -rf cache/*/*
```

## Templates de Chat

### Template 1: Executar Agente

```
Sou o {AGENT} Agent. 

Instruções:
- Leia {AGENT}/{AGENT}_HUMAN.md
- Use {AGENT}/{AGENT}_SYSTEM.md como prompt do sistema
- Execute a tarefa descrita
- Salve o resultado em {AGENT}/OUTPUT.md
- Crie o próximo {NEXT_AGENT}/{NEXT_AGENT}_HUMAN.md

Inputs:
- {lista de inputs}
```

### Template 2: Validar Output

```
Valide o output do {AGENT} Agent:

1. Verifique se {AGENT}/OUTPUT.md existe
2. Valide se o JSON é válido
3. Compare com o schema em {AGENT}/{AGENT}_SYSTEM.md
4. Compare com o exemplo em {AGENT}/examples/EXAMPLE_OUTPUT.md
5. Liste quaisquer problemas encontrados
```

### Template 3: Continuar Pipeline

```
Continue o pipeline a partir do {AGENT} Agent:

1. Verifique se todos os outputs anteriores existem:
   - {lista de outputs anteriores}
2. Execute o {AGENT} Agent seguindo {AGENT}/{AGENT}_HUMAN.md
3. Valide o output gerado
4. Se bem-sucedido, continue para o próximo agente
```

## Dicas de Produtividade

1. **Use @ para mencionar arquivos**: `@scanner/SCANNER_HUMAN.md` no chat
2. **Use @codebase para buscar**: `@codebase como validar JSON?`
3. **Crie snippets**: Salve templates de chat como snippets
4. **Use múltiplas abas**: Uma para cada agente
5. **Documente problemas**: Anote issues encontrados para referência futura

## Personalização

Você pode personalizar o `.cursor-config.yaml` para:
- Adicionar atalhos personalizados
- Configurar macros
- Definir comportamentos padrão

Exemplo:

```yaml
shortcuts:
  - name: "Run Scanner"
    command: "cursor:agent"
    args: ["scanner/SCANNER_HUMAN.md"]
  
  - name: "Validate JSON"
    command: "cursor:validate"
    args: ["{current_file}"]
```

## Recursos Adicionais

- [Documentação do Cursor](https://cursor.sh/docs)
- [Guia de Agentes do Cursor](https://cursor.sh/docs/agents)
- [Atalhos de Teclado](https://cursor.sh/docs/shortcuts)


