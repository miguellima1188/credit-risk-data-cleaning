# Qual é o limite de crédito médio (limit_bal) e a idade média (age) 
# para cada combinação de Nível Educacional e Status de Inadimplência?

library(tidyverse)
library(janitor)

url <- "https://azuremlexamples.blob.core.windows.net/datasets/credit_card/default_of_credit_card_clients.csv"
credito_df <- read.csv(url)

# Vamos mudar os nomes das colunas
novos_nomes_colunas <- as.character(credito_df[1, ])
colnames(credito_df) <- novos_nomes_colunas
credito_df <- credito_df[-1, ]

# Vamos aplicar a limpeza rápida com o janitor::clean_names()
credito_limpo <- clean_names(credito_df)

# Transformando limit_bal e age em número
credito_limpo$limit_bal <- as.integer(credito_limpo$limit_bal)
credito_limpo$age <- as.integer(credito_limpo$age)


# Usando o %>%, mutate, group_by e summarise
credito_resumo <- credito_limpo %>% 
  mutate(credito_limpo,
         nivel_educacional = case_when(
         education == 1 ~ "Pos-Graduacao",
         education == 2 ~ "Universidade",
         education == 3 ~ "Ensino Medio",
         TRUE ~ "Outros")) %>% 
  mutate(credito_limpo,
         status_pagamento = case_when(
           default_payment_next_month == 1 ~ "Inadimplente",
           default_payment_next_month == 0 ~ "Adimplente"
         )) %>% 
  group_by(nivel_educacional, status_pagamento) %>% 
  summarise(limite_medio= mean(limit_bal),
            idade_media = mean(age),
            total_clientes = n())

print(credito_resumo)
