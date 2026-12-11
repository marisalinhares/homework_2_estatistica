## Parametros herdados da Questao 1 
M_mod_100 <- 69
n <- 50
p <- 0.05 + M_mod_100 / 200

m  <- n * p                    # E[X]
dp <- sqrt(n * p * (1 - p))    # DP(X), o "c" do enunciado (evita ocultar c())

## Item 1: N, p_alerta e Poisson
N        <- round(m * 1e6)
p_alerta <- dp / N
lambda   <- N * p_alerta       # igual a DP(X)

cat(sprintf("p = %.3f | m = %.2f | c = %.6f\n", p, m, dp))
cat(sprintf("N = %.0f | p_alerta = %.6e | lambda = %.6f\n", N, p_alerta, lambda))

y <- 0:50
dif <- abs(dbinom(y, N, p_alerta) - dpois(y, lambda))
sum(dif) / 2
