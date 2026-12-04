
"""
Conteúdo exibido em cada área restrita do BioSegura.

Depois que o reconhecimento facial libera a entrada, o usuário é
direcionado para a página da área acessada. Cada área corresponde a um
nível de segurança do enunciado da APS:

    Nível 1 - Área Geral: informações liberadas a todos os funcionários.
    Nível 2 - Área dos Diretores: informações dos diretores de divisão.
    Nível 3 - Cofre de Segurança Máxima: exclusivo do ministro.

Todos os dados abaixo são FICTÍCIOS e servem apenas para a demonstração.
"""


CONTEUDO_POR_NIVEL = {
    1: {
        "titulo": "Informações de acesso geral",
        "classificacao": "USO INTERNO",
        "descricao": (
            "Informações liberadas a todos os funcionários do Ministério "
            "do Meio Ambiente que possuem cadastro biométrico."
        ),
        "indicadores": [
            {"rotulo": "Propriedades fiscalizadas no trimestre", "valor": "1.248"},
            {"rotulo": "Autos de infração emitidos", "valor": "86"},
            {"rotulo": "Amostras de solo e água em análise", "valor": "312"},
        ],
        "tabela": {
            "titulo": "Comunicados internos",
            "colunas": ["Data", "Assunto", "Setor"],
            "linhas": [
                ["10/11/2026", "Calendário de fiscalizações de dezembro", "Coordenação Geral"],
                ["04/11/2026", "Atualização do manual de coleta de amostras", "Laboratório Central"],
                ["28/10/2026", "Treinamento obrigatório sobre a LGPD", "Recursos Humanos"],
                ["21/10/2026", "Novo fluxo de cadastro biométrico", "Tecnologia da Informação"],
            ],
        },
        "observacao": (
            "Dúvidas sobre os comunicados devem ser encaminhadas ao setor "
            "responsável indicado em cada linha."
        ),
    },
    2: {
        "titulo": "Relatórios das diretorias",
        "classificacao": "RESTRITO - DIRETORES",
        "descricao": (
            "Relatórios de fiscalização consolidados por divisão. Acesso "
            "permitido somente a diretores de divisão (nível 2) e ao "
            "ministro (nível 3)."
        ),
        "indicadores": [
            {"rotulo": "Propriedades sob investigação", "valor": "47"},
            {"rotulo": "Processos encaminhados à Procuradoria", "valor": "19"},
            {"rotulo": "Operações planejadas para o próximo mês", "valor": "6"},
        ],
        "tabela": {
            "titulo": "Investigações em andamento por divisão",
            "colunas": ["Divisão", "Região", "Propriedades", "Situação"],
            "linhas": [
                ["Fiscalização Agrícola", "Centro-Oeste", "18", "Em análise laboratorial"],
                ["Recursos Hídricos", "Sudeste", "11", "Aguardando laudo"],
                ["Controle de Substâncias", "Sul", "9", "Operação programada"],
                ["Biodiversidade", "Norte", "9", "Coleta de evidências"],
            ],
        },
        "observacao": (
            "Os relatórios desta área não devem ser compartilhados fora das "
            "diretorias sem autorização do gabinete do ministro."
        ),
    },
    3: {
        "titulo": "Cofre: registro confidencial de toxinas",
        "classificacao": "ULTRASSECRETO - MINISTRO",
        "descricao": (
            "Informações estratégicas sobre o uso de substâncias tóxicas "
            "proibidas. Acesso exclusivo do Ministro do Meio Ambiente."
        ),
        "indicadores": [
            {"rotulo": "Propriedades com uso de substâncias proibidas", "valor": "23"},
            {"rotulo": "Bacias hidrográficas com contaminação confirmada", "valor": "4"},
            {"rotulo": "Substâncias sob monitoramento especial", "valor": "7"},
        ],
        "tabela": {
            "titulo": "Ocorrências confirmadas",
            "colunas": ["Código", "Substância", "Propriedade", "Impacto", "Ação prevista"],
            "linhas": [
                ["OC-0311", "Substância T-07", "PR-0142 (Centro-Oeste)", "Contaminação de rio", "Interdição imediata"],
                ["OC-0298", "Substância T-02", "PR-0087 (Sudeste)", "Lençol freático", "Operação conjunta com a PF"],
                ["OC-0276", "Substância T-11", "PR-0215 (Sul)", "Mortandade de peixes", "Ação civil pública"],
                ["OC-0254", "Substância T-07", "PR-0033 (Norte)", "Área de preservação", "Embargo da área"],
            ],
        },
        "observacao": (
            "A divulgação destas informações pode comprometer investigações "
            "em andamento. Todo acesso a esta área é registrado no histórico."
        ),
    },
}


def conteudo_da_area(nivel_minimo):
    """Devolve o conteúdo correspondente ao nível exigido pela área."""
    return CONTEUDO_POR_NIVEL.get(int(nivel_minimo), CONTEUDO_POR_NIVEL[1])
