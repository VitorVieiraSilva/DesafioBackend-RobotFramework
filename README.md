# DesafioBackend-RobotFramework

Desafio backend utilizando Robot Framework e a API pública ViaCEP para testes de consulta de CEP.

## Pré-requisitos

- Python 3.8 ou superior
- Robot Framework
- Robot Framework Requests Library

## Instalação

1. Clone o repositório:
   ```bash
   git clone https://github.com/seu-usuario/DesafioBackend-RobotFramework.git
   cd DesafioBackend-RobotFramework
   ```

2. Instale as dependências:
   ```bash
   pip install -r requirements.txt
   ```

## Como Executar os Testes

Para executar os testes localmente:

```bash
robot -d ./results tests/
```

Os resultados serão salvos na pasta `results/`, incluindo:
- `log.html`: Log detalhado da execução
- `output.xml`: Saída em formato XML
- `report.html`: Relatório resumido

## Estrutura do Projeto

```
DesafioBackend-RobotFramework/
├── .github/
│   └── workflows/
│       └── api_workflow.yml          # Workflow do GitHub Actions
├── requirements.txt                  # Dependências do Python
├── resources/
│   └── consultaCep.resource          # Recursos e keywords para os testes
├── results/                          # Resultados dos testes (gerados automaticamente)
├── tests/
│   └── consultaCep.robot             # Arquivo de testes do Robot Framework
└── README.md                         # Este arquivo
```

## Execução via GitHub Actions

Os testes são executados automaticamente no GitHub Actions sempre que houver um push ou pull request na branch `main`. O workflow:

1. Configura o ambiente com Python e dependências
2. Executa os testes
3. Faz upload dos resultados como artefatos

Para visualizar os resultados:
1. Vá para a aba "Actions" no repositório
2. Selecione o workflow mais recente
3. Baixe os artefatos da seção "Artifacts"

## Contribuição

Sinta-se à vontade para abrir issues ou pull requests para melhorias no projeto.
