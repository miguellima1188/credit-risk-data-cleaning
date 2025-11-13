# Projeto: Análise de Risco de Crédito (Semana 2)

Este repositório contém a análise de limpeza e transformação de dados do dataset "Default of Credit Card Clients", como parte do treinamento de R + Relatórios.

O objetivo deste projeto é transformar dados brutos de clientes em um formato limpo, estruturado e pronto para a modelagem de risco e relatórios executivos.

---

## Objetivo da Análise

O objetivo principal desta etapa (Semana 2) é:

1.  **Limpar** nomes de colunas inconsistentes (ex: `LIMIT_BAL` -> `limit_bal`).
2.  **Transformar** variáveis codificadas (ex: `education = 1`) em variáveis categóricas legíveis (ex: `nivel_educacional = "Pos-Graduacao"`).
3.  **Filtrar** dados irrelevantes ou "sujos" (ex: `marriage = 0`).
4.  **Resumir** os dados para gerar os primeiros insights de negócio, como o perfil de limite e idade por nível educacional e status de inadimplência.

---

## Ferramentas e Pacotes Utilizados

Este projeto depende dos seguintes pacotes do R, que compõem o ecossistema `tidyverse` e o `janitor`:

* **`{tidyverse}`**: A coleção principal de pacotes para ciência de dados.
* **`{dplyr}`**: Usado para a gramática da manipulação de dados (os 5 verbos).
* **`{readr}`**: (Implícito) Usado para leitura rápida de CSVs.
* **`{janitor}`**: Usado para a limpeza inicial e automática dos nomes das colunas (`clean_names()`).

---

## Fluxo de Trabalho (Workflow)

O pipeline de análise principal está contido em `scripts/Semana_2.R` e `scripts/Mini-teste_S02`. O fluxo de trabalho segue os 5 verbos principais do `{dplyr}`:

1.  **Carregar:** `read.csv()` é usado para carregar os dados brutos.
2.  **Limpar Nomes:** `janitor::clean_names()` padroniza todas as colunas.
3.  **Transformar (`mutate`):** `case_when()` é usado para criar colunas descritivas (`nivel_educacional`, `status_pagamento`).
4.  **Agrupar (`group_by`):** Os dados são agrupados por `nivel_educacional` e `status_pagamento`.
5.  **Resumir (`summarise`):** `mean()` e `n()` são usados para calcular as estatísticas agregadas (ex: `limite_medio`).