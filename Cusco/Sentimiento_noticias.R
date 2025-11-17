
## 1) Instalar el paquete sentometrics
install.packages("sentometrics")
install.packages("readxl")
install.packages("writexl")

library("sentometrics")
library("readxl")
library("writexl")

getwd()
#setwd("C:/Users/buser/OneDrive - BCRP/Dep. EE Drive/9 Indicador de Sentimientos/Indicador de Sentimientos Cusco/")
setwd("C:/Users/jktm0/OneDrive/Escritorio/jupyter/webscraping/Cusco/Indicador de Sentimientos Cusco")

cusco_noticias = read.csv("2024-12-05 noticias_cusco_english.csv")
df = data.frame(cusco_noticias)

df['1']<-NA
df['2']<-NA
df['3']<-NA
df['4']<-NA
df['5']<-NA
df['6']<-NA
df['7']<-NA
df['8']<-NA
df['9']<-NA
df['10']<-NA

for(x in 1:315){
  news <- df[x,14]
  
  s1 <- compute_sentiment(news, sento_lexicons(list_lexicons[c("GI_en", "LM_en", "HENRY_en")],list_valence_shifters[["en"]], do.split = FALSE), how = "counts")
  s2 <- compute_sentiment(news, sento_lexicons(list_lexicons[c("GI_en", "LM_en", "HENRY_en")], do.split = TRUE), how = "counts")
  df[x,15] <- sum(s1[['word_count']])
  df[x,16] <- sum(s1[['GI_en']])
  df[x,17] <- sum(s2[['GI_en_POS']])
  df[x,18] <- sum(s2[['GI_en_NEG']])
  df[x,19] <- sum(s1[['LM_en']])
  df[x,20] <- sum(s2[['LM_en_POS']])
  df[x,21] <- sum(s2[['LM_en_NEG']])
  df[x,22] <- sum(s1[['HENRY_en']])
  df[x,23] <- sum(s2[['HENRY_en_POS']])
  df[x,24] <- sum(s2[['HENRY_en_NEG']])
  print(x)
  }

write.csv(df, "2024-12-05 noticias_cusco_english R.csv", row.names = FALSE)




df$Texto1 <- substr(df$Texto1,1,32700)
df$Text_spanish <- substr(df$Text_spanish,1,32700)
df$Text_english <- substr(df$Text_english,1,32700)

write_xlsx(df,"12_05_noticias_cusco_english_R.xlsx")
#write_xlsx(df,"Cusco_noticias_0_english_R.xlsx")
