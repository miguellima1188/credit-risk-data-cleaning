url <- "https://azuremlexamples.blob.core.windows.net/datasets/credit_card/default_of_credit_card_clients.csv"
credito_df <- read.csv(url)

# Vamos ver os nomes das colunas
names(credito_df)

# Vamos mudar os nomes das colunas
novos_nomes_colunas <- as.character(credito_df[1, ])
colnames(credito_df) <- novos_nomes_colunas
credito_df <- credito_df[-1, ]
names(credito_df)

library(janitor)

# Vamos aplicar a limpeza rápida com o janitor::clean_names()
df_limpo <- clean_names(credito_df)
names(df_limpo)

# Vamos manter apenas as colunas que nos interessam para a análise
# Vamos focar apenas nos dados demográficos e no limite
library(tidyverse)
df_demografico <- select(df_limpo, id, limit_bal, sex, education, marriage, age, default_payment_next_month)

# Verificando o resultado
head(df_demografico)

# Filtrar apenas clientes casados (marriage == 1)
df_casados <- filter(df_limpo, marriage == 1)

# Filtrar clientes solteiros (marriage == 2) E com mais de 40 anos
df_solteiros_40mais <- filter(df_limpo, marriage == 2 & age > 40)

# Verificar (compare o N de linhas)
nrow(df_limpo)
nrow(df_casados)
nrow(df_solteiros_40mais)

# Transformando limit_bal e age em número
df_limpo$limit_bal <- as.integer(df_limpo$limit_bal)
df_limpo$age <- as.integer(df_limpo$age)

# Criar uma coluna categórica para "Nível de Educação"
# (Lembrando: 1=Pós, 2=Univ, 3=Médio. Vamos simplificar)
df_mutado <- mutate(df_limpo,
                    education_desc = case_when(
                      education == 1 ~ "Pos-Graduacao",
                      education == 2 ~ "Universidade",
                      education == 3 ~ "Ensino Medio",
                      TRUE ~ "Outros" # 'TRUE' age como um 'else'
                    ))

# Vamos verificar as novas colunas
head(select(df_mutado, education, education_desc))

# O Pipe %>% - Otimizando a Escrita
df_final_pipe <- df_limpo %>%
  filter(age > 50) %>%
  select(limit_bal, sex, age)

# Qual o limite de crédito (limit_bal) MÉDIO por nível de Educação?

media_limite_educ <- df_mutado %>%
  group_by(education_desc) %>%
  summarise(media_limite = mean(limit_bal),
            contagem_clientes = n())

print(media_limite_educ)


# Qual a IDADE média e o LIMITE máximo por Estado Civil (Marriage)?
# Vamos limpar os valores 0 e 3)

resumo_casamento <- df_limpo %>%
  filter(marriage %in% c(1, 2)) %>% # %in% significa "está na lista"
  group_by(marriage) %>%
  summarise(idade_media = mean(age),
            limite_maximo = max(limit_bal),
            n_clientes = n())

print(resumo_casamento)

