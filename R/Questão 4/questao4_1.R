# QUESTÃO 4.1: Geração da amostra emparelhada (n = 100)

# Parâmetros das Questões 1 e 3
M <- 582969
n_req <- 50
p <- 0.05 + (M %% 100) / 200   # p = 0.395

media <- 62
sigma <- 3.5

# Função Box-Muller da Questão 3.1
box_muller <- function(n) {
  n_pares <- ceiling(n / 2)
  U1 <- runif(n_pares, min = 0, max = 1)
  U2 <- runif(n_pares, min = 0, max = 1)
  Z1 <- sqrt(-2 * log(U1)) * cos(2 * pi * U2)
  Z2 <- sqrt(-2 * log(U1)) * sin(2 * pi * U2)
  Z <- c(Z1, Z2)
  return(Z[1:n])
}

temperatura_bm <- function(n) {
  Z <- box_muller(n)
  T_sim <- media + sigma * Z
  return(T_sim)
}

# Geração das 100 observações emparelhadas
set.seed(2026)
n <- 100

X <- rbinom(n, size = n_req, prob = p)
T_cpu <- temperatura_bm(n)

dados_q4 <- data.frame(X = X, T_cpu = T_cpu)
head(dados_q4)
