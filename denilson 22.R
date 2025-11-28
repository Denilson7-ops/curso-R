#Carregar pacotes

library(tidyverse)
library(writexl)
library(dados)
library(readxl)
#### Exportar grafico para arquivo de imagem PNG ####
pinguins_dist <- ggplot(pinguins, 
       aes(x = comprimento_nadadeira,
           y = massa_corporal)) + 
  geom_point(aes(color = especie,
                 shape = especie)) +
  scale_color_manual(values = c("black", "pink", "blue")) + 
  facet_wrap(~ilha) + 
  labs(x = "Comprimento da nadadeira em mm",
       y = "Massa corporal em g",
       color = "Especie",
       shape = "Especie",
       title = "Distribuição de Pinguins",
       subtitle = "Pinguins Gentoo são os maiores") + 
  theme_get()

####Salvar o grafico em um arquivo de imagem com o ggplot .png####

ggsave("Pinguins_distribuição.png",
       plot = pinguins_dist,
       path = NULL,
       width = 10,
       height = 6,
       units = "in",
       dpi = 300,
       limitsize = FALSE)

#### Importar dados de arquivo .csv para o R ####

estudantes <- read_csv("estudantes.csv")
estudantes
view(estudantes)

#### Importar dados em arquivo .xlsx para o R####

estudantes <- read_excel("estudantes.xlsx",
                         col_names = c("estudante_id", "nome_completo",
                                       "comida_favorita", "refeicao_plano", 
                                       "idade"),
                         skip = 1,
                         col_types = c("numeric", "text", "text", 
                                       "text", "text"),
                         na = c("", "N/A"))
estudantes

#### Unioes entre tabelas####

companhias_aereas
view(companhias_aereas)

aeroportos
view(aeroportos)

avioes
view(avioes)

clima
view(clima)

voos
view(voos)

voos2 <- voos |> 
  select(ano, data_hora, origem, destino,
         cauda, companhias_aerea)

voos2

voos2  |> 
  left_join(companhias_aereas)

voos2 |> 
  right_join(clima)

voos2 |> 
  full_join(clima) |> 
view()










