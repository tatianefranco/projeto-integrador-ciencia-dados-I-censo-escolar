#Importar Dataset de Excel e visualizando os dados

dadosinep <- Microdados_INEP_2019_2020_2021
View(dadosinep)

##Carregando os pacotes necessários para o trabalho

install.packages("readxl")
library(readxl)


install.packages("dplyr")     #instalando pacote
library(dplyr)                #carregando o pacote

#funções describe e describe.by (pacote 'psych') - média, desvio, erro, mediana
#instalando pacote 'psych'

install.packages("psych")     #instalando pacote
library(psych)                #carregando o pacote

library(graphics)
library(lattice)

##Possibilidades de camadas de geom://ggplot2.tidyverse.org/reference/

library(ggplot2)

#INSERINDO UMA COLUNA DE QUANTIDADE para somar cada linha como sendo 1 entidade

dadosinep$quantidade <- gl(1,673890, labels = 1)

#Ver quantidade de linhas e o tipo das variáveis

print(glimpse(dadosinep))

#Modificando a coluna quantidade fct para númerica

dadosinep$quantidade <- as.numeric(dadosinep$quantidade)

#para ter um exemplo das primeiras linhas dos dados

head(dadosinep)

ls()      #para ver o que tem no workspace

class(dadosinep)

str(dadosinep)   #

print(summary(dadosinep))

#frequências absolutas por coluna

table(dadosinep$NO_REGIAO)
table(dadosinep$TP_SITUACAO_FUNCIONAMENTO)
table(dadosinep$ANO_BASE_CENSO)

#tabelas de referências cruzadas com uma coluna e uma linha

prop.table(
table(
      dadosinep$NO_REGIAO,
      dadosinep$ANO_BASE_CENSO,
      dadosinep$quantidade
))


#frequências relativas ou %

prop.table(table(dadosinep$NO_REGIAO))
prop.table(table(dadosinep$TP_SITUACAO_FUNCIONAMENTO))
prop.table(table(dadosinep$IN_INTERNET))
prop.table(table(dadosinep$IN_BANDA_LARGA))

#TABELAS CRUZaDAS COM AS FREQUÊNCIAS EM PERCENTUAL DE ESCOLAS POR ANO
#visualizando os dados

prop.table(
  table(
    dadosinep$NO_REGIAO,
    dadosinep$ANO_BASE_CENSO,
    dadosinep$IN_INTERNET,
    dadosinep$IN_BANDA_LARGA
  )
)



#####################-Medidas para variáveis quantitativas- ######################


#formas de obter os valores de medidas de tendências =
#função summary - fornece média, mediana, quartis e valores mín e max


summary(resumo_dados$NO_REGIAO)
summary(resumo_dados$ANO_BASE_CENSO)


###usando o group_by do pacote dplyr para montar uma tabela agrupada
#com operador pip '%>%' ou ctrl + shift + n

resumo_dados <- dadosinep %>%
  group_by(NO_REGIAO, ANO_BASE_CENSO,
           TP_SITUACAO_FUNCIONAMENTO, IN_INTERNET, IN_BANDA_LARGA) %>%
  summarise(Total = sum(quantidade))
resumo_dados


#filtrando os dados necessários para criação das tabelas


Escolas_ativas21 <- resumo_dados %>% filter(TP_SITUACAO_FUNCIONAMENTO == 1, ANO_BASE_CENSO == 2021)

Com_Internet21 <- resumo_dados %>% filter(TP_SITUACAO_FUNCIONAMENTO ==1, ANO_BASE_CENSO == 2021, IN_INTERNET == 1)

Com_Internet_BandaLarga21 <- resumo_dados %>% filter(TP_SITUACAO_FUNCIONAMENTO ==1,ANO_BASE_CENSO == 2021, IN_INTERNET == 1, IN_BANDA_LARGA ==1)


                                 #visualizando o gráfico

#######################DESENVOLVIMENTO DOS GRÁFICOS --#####################

#As três principais camadas: dados, estética 'aes e geom

#gráfico de pontos por ano base censo

ggplot(data = Com_Internet21, aes(x = Total, y = NO_REGIAO)) +
  geom_point()

ggplot(data = Com_Internet_BandaLarga21, aes(x = Total, y = NO_REGIAO)) +
  geom_point()


#Visualizando um gráfico de Boxplot

ggplot(data = Com_Internet21)+
  geom_boxplot(aes(x = NO_REGIAO, y = Total))

ggplot(data = Com_Internet_BandaLarga21)+
  geom_boxplot(aes(x = NO_REGIAO, y = Total))

#TIRANDO O FILTRO DE ANO DAS TABELAS PARA VISUALIZAR A EVOLUÇÃO POR ANO

#Visualizando a evolução por ano.

Escolas_ativas <- dadosinep %>% filter(TP_SITUACAO_FUNCIONAMENTO == 1)

Com_Internet <- dadosinep %>% filter(TP_SITUACAO_FUNCIONAMENTO ==1, IN_INTERNET == 1)

Com_Internet_BandaLarga <- dadosinep %>% filter(TP_SITUACAO_FUNCIONAMENTO ==1, IN_INTERNET == 1, IN_BANDA_LARGA ==1)

#Visualizando os gráficos por ano Base Censo com barras

ggplot(data = Com_Internet) +
  geom_bar(aes(x = ANO_BASE_CENSO, Y = ..count..))

ggplot(data = Com_Internet_BandaLarga) +
  geom_bar(aes(x = ANO_BASE_CENSO, Y = ..count..))


#### analisando as tabelas finais com quantidades relativas

#PRIMEIRAMENTE A TABELA COM INTERNET 21

resumodados <- dadosinep %>%
  filter(TP_SITUACAO_FUNCIONAMENTO == 1, IN_INTERNET == 1, ANO_BASE_CENSO == 2021)

prop.table(
  table(
    resumodados$NO_REGIAO,
    resumodados$ANO_BASE_CENSO
  )
)

#ANALISANDO TAMBÉM A TABELA COM INTERNET E BANDA LARGA 21

resumo_dados1 <- dadosinep %>%
  filter(TP_SITUACAO_FUNCIONAMENTO == 1, ANO_BASE_CENSO == 2021)

prop.table(table(resumo_dados1$IN_INTERNET))
prop.table(table(resumo_dados1$IN_BANDA_LARGA))

prop.table(
  table(
    resumo_dados1$NO_REGIAO,
    resumo_dados1$ANO_BASE_CENSO
  )
)
