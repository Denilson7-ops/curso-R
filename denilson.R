# Introdução ao R

# A ordem dos comandos é importante

#### Tem algo escondido aqui ####
# Oi :)

2+2+5+5

7/200*30

sin(2)

x <- 7
x !=7
y <- x*3

t <- "hello everybody"
t <- c("alto", "medio")

t_factpr <- as.factor(t)
levels (t_factpr)

df <- data.frame(col1= 1:4, col2= c(T, T, F, F))


install.packages ("writexl", dependencies = TRUE)
install.packages("dados")
library(writexl)
library(readxl)
library(tidyverse)
library("dados")

pinguins
View(pinguins)
#### Grafico de dispersão com o ggplot2####

ggplot(data = pinguins, 
       aes(x= comprimento_nadadeira,
           y= massa_corporal)) + 
  geom_point(aes(color = especie, shape = ilha))

#### Gráfico de barras com pacote ggplot2####

ggplot(pinguins,
       aes(x= fct_infreq(especie))) + 
  geom_bar()

ggplot(pinguins,
       aes(x = ilha,
           fill = especie)) + 
  geom_bar()

#### Grafico de boxplot ####

ggplot(pinguins, 
       aes(x = especie,
           y = massa_corporal)) +
  geom_boxplot()

#### Grafico de densidade ####

ggplot(pinguins,
       aes(x = massa_corporal, 
           color = especie)) + 
  geom_density(linewidth = 1.0)

#### Dividindo o grafico em facetas ####

ggplot (pinguins,
        aes(x = comprimento_nadadeira,
            y = massa_corporal)) + 
  geom_point(aes(color = especie, shape = especie)) + 
  facet_wrap(~ilha)

#### Customizar graficos ####
ggplot(pinguins, 
       aes(x = comprimento_nadadeira,
           y = massa_corporal)) + 
  geom_point(aes(color = especie,
                 shape = especie)) +
scale_color_manual(values = c("black", "yellow", "blue")) + 
facet_wrap(~ilha) + 
labs(x = "Comprimento da nadadeira em mm",
     y = "Massa corporal em g",
     color = "Especie",
     shape = "Especie",
     title = "Distribuição de Pinguins",
     subtitle = "Pinguins Gentoo são os maiores") + 
  theme_get()


