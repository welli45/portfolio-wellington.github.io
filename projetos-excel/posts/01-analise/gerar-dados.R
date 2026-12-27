# Gera a planilha fictícia usada no tutorial "Análise descritiva de dados usando Excel"

# Instale o pacote, caso ainda não esteja instalado
if (!require("writexl")) install.packages("writexl")

# Carregue o pacote
library(writexl)

# Gerar dados fictícios para 1000 linhas
set.seed(123) # Para reprodutibilidade
n <- 1000

dados_negocios <- data.frame(
  Mes = sample(c("Janeiro", "Fevereiro", "Março", "Abril", "Maio", "Junho",
                 "Julho", "Agosto", "Setembro", "Outubro", "Novembro", "Dezembro"),
               n, replace = TRUE),
  Produto = sample(c("Produto A", "Produto B", "Produto C", "Produto D"), n, replace = TRUE),
  Categoria = sample(c("Eletrônicos", "Vestuário", "Cosméticos", "Alimentos"), n, replace = TRUE),
  Região = sample(c("Norte", "Sul", "Sudeste", "Centro-Oeste", "Nordeste"), n, replace = TRUE),
  Vendas = round(runif(n, min = 5000, max = 100000), 2), # Valores entre 5.000 e 100.000
  Custo = round(runif(n, min = 3000, max = 80000), 2),  # Valores entre 3.000 e 80.000
  Lucro_Porcento = round(runif(n, min = 5, max = 50), 1),  # Percentual de lucro entre 5% e 50%
  Clientes_Atendidos = sample(50:500, n, replace = TRUE)   # Número de clientes entre 50 e 500
)

# Exportar para Excel
write_xlsx(dados_negocios, "dados_negocios_1000_linhas.xlsx")

# Mensagem de sucesso
cat("Planilha 'dados_negocios_1000_linhas.xlsx' gerada com sucesso na pasta de trabalho!")
