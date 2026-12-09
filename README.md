# Projeto Integrador em Ciência de Dados I: Censo Escolar e informatização das escolas

Análise dos microdados do Censo Escolar (INEP) de 2019 a 2021 para verificar se as escolas de educação básica no Brasil estão se informatizando e como isso varia entre regiões e esferas administrativas (municipal, estadual, federal e privada).

> **Data de referência da análise:** microdados do Censo Escolar de 2019, 2020 e 2021. A análise original foi apresentada em dezembro de 2022. Os números deste repositório são os do trabalho original, não foram recalculados.

## Pergunta de negócio

As escolas estão se informatizando ao longo dos três anos? Em quais regiões e esferas administrativas a informatização está mais avançada? Essas respostas podem orientar a oferta de sistemas de controle de entradas, saídas e horários.

## Dados

- **Fonte:** [Microdados do Censo Escolar, INEP](https://www.gov.br/inep/pt-br/acesso-a-informacao/dados-abertos/microdados/censo-escolar)
- **Período:** 2019, 2020 e 2021
- **Volume:** o trabalho original consolidou as três bases em uma tabela com 673.890 linhas e 48 variáveis, selecionadas a partir de cerca de 370 colunas do dicionário de dados.
- **Licença:** dados abertos do INEP.

Os arquivos brutos não estão no repositório, por causa do tamanho. Para reproduzir, baixe os três arquivos ZIP no link acima e extraia-os em `data/raw/`.

## Etapas

1. Leitura da documentação do Censo (orientações, mapa de coleta e dicionário de dados).
2. Consolidação dos três anos em um único DataFrame.
3. Seleção das colunas relevantes: localização, dependência administrativa, situação de funcionamento, energia, computadores, tablets e internet.
4. Filtro de escolas em funcionamento.
5. Agregações por região, UF e esfera administrativa, com indicadores percentuais.
6. Visualizações e dashboard em Power BI.

## Principais resultados

Resultados completos e gráficos serão incluídos aqui.

Um resumo do trabalho original, para referência:

- O número de escolas que responderam ao Censo praticamente não mudou entre 2019 e 2021.
- A esfera municipal concentra a maior parte das escolas, seguida da privada, estadual e federal.
- O acesso à internet é menor nas escolas municipais e maior nas federais.

Esses números precisam ser conferidos na reprodução antes de serem citados em outro contexto.

## Dashboard

O dashboard em Power BI está na pasta `powerbi/`, com as telas exportadas em `imagens/`.

## Código

O script usado no relatório do Projeto Integrador II está em `src/script_integrador_II_censo.R`, na versão original, sem alterações. Ele usa R com os pacotes dplyr, psych, ggplot2 e readxl.

Para executar, é preciso antes criar o objeto `Microdados_INEP_2019_2020_2021` com a base consolidada dos três anos. Como o script foi escrito como anotação de trabalho, pode haver ajustes necessários para rodar do início ao fim, por exemplo a tabela `resumo_dados`, que é usada antes de ser criada. Esses ajustes ainda não foram feitos.

## Como reproduzir

```bash
git clone https://github.com/tatianefranco/projeto-integrador-ciencia-dados-I-censo-escolar.git
cd projeto-integrador-ciencia-dados-I-censo-escolar
pip install -r requirements.txt
jupyter notebook notebooks/
```

## Estrutura

```
├── README.md
├── requirements.txt
├── data/          microdados brutos (não versionados)
├── notebooks/     análise exploratória e consolidação
├── src/           script R original do Projeto Integrador II e funções reutilizáveis
├── powerbi/       arquivo .pbix do dashboard
└── imagens/       telas do dashboard e gráficos
```

## Limitações

- A análise cobre apenas três anos, o que limita conclusões sobre tendência.
- A variável de informatização depende da resposta da escola ao questionário, sem auditoria dos dados.
- O trabalho original foi feito em Excel. Esta versão usa Python, e os números devem ser conferidos.

## Tecnologias

Python, pandas, Jupyter, Power BI.

## Status

Em desenvolvimento.
