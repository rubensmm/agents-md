#!/bin/bash
# cleanup.sh - Limpa outputs de execução anterior para começar nova análise

set -e

# Cores para output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# Diretório base do projeto
BASE_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$BASE_DIR"

# Agentes
AGENTS=("scanner" "analyzer" "draft" "verify" "propose")

# Função para limpar outputs intermediários
clean_intermediate_outputs() {
    echo -e "${YELLOW}Limpando outputs intermediários...${NC}"
    
    for agent in "${AGENTS[@]}"; do
        # Limpar OUTPUT.md
        if [ -f "$agent/OUTPUT.md" ]; then
            echo "  - Removendo $agent/OUTPUT.md"
            rm "$agent/OUTPUT.md"
        fi
        
        # Remover HUMAN.md criados automaticamente (mas manter originais se existirem)
        # Verificamos se o arquivo foi criado automaticamente verificando se tem conteúdo específico
        # Por enquanto, vamos apenas remover se existir e recriar o template vazio
        if [ -f "$agent/${agent^^}_HUMAN.md" ]; then
            # Verificar se é um arquivo criado automaticamente (contém "criado automaticamente")
            if grep -q "criado automaticamente\|criado pelo" "$agent/${agent^^}_HUMAN.md" 2>/dev/null; then
                echo "  - Removendo $agent/${agent^^}_HUMAN.md (criado automaticamente)"
                rm "$agent/${agent^^}_HUMAN.md"
            fi
        fi
    done
    
    echo -e "${GREEN}✓ Outputs intermediários limpos${NC}"
}

# Função para limpar pasta OUTPUTS/
clean_outputs_folder() {
    local project_name="$1"
    
    if [ -z "$project_name" ]; then
        # Limpar tudo em OUTPUTS/
        echo -e "${YELLOW}Limpando pasta OUTPUTS/ completamente...${NC}"
        if [ -d "OUTPUTS" ]; then
            find OUTPUTS -mindepth 1 -maxdepth 1 -type d -exec rm -rf {} +
            echo -e "${GREEN}✓ Pasta OUTPUTS/ limpa${NC}"
        else
            echo -e "${YELLOW}  Pasta OUTPUTS/ não existe${NC}"
        fi
    else
        # Limpar apenas projeto específico
        echo -e "${YELLOW}Limpando projeto '$project_name' em OUTPUTS/...${NC}"
        if [ -d "OUTPUTS/$project_name" ]; then
            rm -rf "OUTPUTS/$project_name"
            echo -e "${GREEN}✓ Projeto '$project_name' removido${NC}"
        else
            echo -e "${YELLOW}  Projeto '$project_name' não encontrado em OUTPUTS/${NC}"
        fi
    fi
}

# Função para restaurar templates vazios
restore_templates() {
    echo -e "${YELLOW}Restaurando templates vazios...${NC}"
    
    for agent in "${AGENTS[@]}"; do
        # Criar OUTPUT.md vazio se não existir
        if [ ! -f "$agent/OUTPUT.md" ]; then
            touch "$agent/OUTPUT.md"
            echo "  - Criado $agent/OUTPUT.md (vazio)"
        fi
    done
    
    echo -e "${GREEN}✓ Templates restaurados${NC}"
}

# Função de ajuda
show_help() {
    cat << EOF
Uso: $0 [OPÇÕES]

Limpa outputs de execução anterior para começar nova análise.

OPÇÕES:
    --all                  Limpa tudo (outputs intermediários + OUTPUTS/)
    --intermediate-only    Limpa apenas outputs intermediários (mantém OUTPUTS/)
    --outputs-only         Limpa apenas OUTPUTS/ (mantém outputs intermediários)
    --project <nome>       Limpa apenas um projeto específico em OUTPUTS/
    --restore-templates    Restaura templates vazios após limpeza
    --help                 Mostra esta ajuda

EXEMPLOS:
    # Limpar tudo para nova execução
    $0 --all

    # Limpar apenas outputs intermediários (manter OUTPUTS/)
    $0 --intermediate-only

    # Limpar apenas um projeto específico
    $0 --project ai-agent-service

    # Limpar OUTPUTS/ completamente
    $0 --outputs-only

    # Limpar tudo e restaurar templates
    $0 --all --restore-templates

EOF
}

# Processar argumentos
CLEAN_INTERMEDIATE=false
CLEAN_OUTPUTS=false
PROJECT_NAME=""
RESTORE_TEMPLATES=false

while [[ $# -gt 0 ]]; do
    case $1 in
        --all)
            CLEAN_INTERMEDIATE=true
            CLEAN_OUTPUTS=true
            shift
            ;;
        --intermediate-only)
            CLEAN_INTERMEDIATE=true
            shift
            ;;
        --outputs-only)
            CLEAN_OUTPUTS=true
            shift
            ;;
        --project)
            CLEAN_OUTPUTS=true
            PROJECT_NAME="$2"
            shift 2
            ;;
        --restore-templates)
            RESTORE_TEMPLATES=true
            shift
            ;;
        --help)
            show_help
            exit 0
            ;;
        *)
            echo -e "${RED}Erro: Opção desconhecida '$1'${NC}"
            echo "Use --help para ver opções disponíveis"
            exit 1
            ;;
    esac
done

# Se nenhuma opção foi fornecida, mostrar ajuda
if [ "$CLEAN_INTERMEDIATE" = false ] && [ "$CLEAN_OUTPUTS" = false ]; then
    echo -e "${YELLOW}Nenhuma opção fornecida.${NC}"
    echo ""
    show_help
    exit 0
fi

# Executar limpeza
echo -e "${GREEN}=== Limpeza de Execução Anterior ===${NC}"
echo ""

if [ "$CLEAN_INTERMEDIATE" = true ]; then
    clean_intermediate_outputs
    echo ""
fi

if [ "$CLEAN_OUTPUTS" = true ]; then
    clean_outputs_folder "$PROJECT_NAME"
    echo ""
fi

if [ "$RESTORE_TEMPLATES" = true ]; then
    restore_templates
    echo ""
fi

echo -e "${GREEN}=== Limpeza concluída! ===${NC}"
echo ""
echo "Próximos passos:"
echo "1. Atualize REPOSITORY_PATH no ORCHESTRATOR.md"
echo "2. Comece pelo Scanner Agent: abra scanner/SCANNER_HUMAN.md"

