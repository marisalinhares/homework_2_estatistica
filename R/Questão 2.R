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

## Item 2: 
momentos <- data.frame(
  Medida   = c("E[Y]", "Var(Y)"),
  Binomial = c(N * p_alerta, N * p_alerta * (1 - p_alerta)),
  Poisson  = c(lambda, lambda)
)
momentos$Dif_absoluta <- abs(momentos$Binomial - momentos$Poisson)
momentos$Dif_relativa <- momentos$Dif_absoluta / momentos$Binomial
print(momentos, digits = 10, row.names = FALSE)

## Comparacao teorica entre as PMFs --------------------------------------
# A massa de probabilidade acima de y = 50 e desprezivel para este lambda.
y <- 0:50
dif <- abs(dbinom(y, N, p_alerta) - dpois(y, lambda))
cat(sprintf("Maior diferenca entre as PMFs: %.3e\n", max(dif)))
cat(sprintf("Distancia de variacao total:   %.3e\n", sum(dif) / 2))
cat(sprintf("Limite de Le Cam (N * p^2):    %.3e\n", N * p_alerta^2))

## Item 3: simulacao pela Binomial exata 
set.seed(2026)                 
n_dias <- 100000
y_sim <- rbinom(n_dias, size = N, prob = p_alerta)

valores  <- 0:max(y_sim)
freq_rel <- tabulate(y_sim + 1, nbins = length(valores)) / n_dias
pmf_pois <- dpois(valores, lambda)

tabela <- data.frame(y = valores, Freq_relativa = freq_rel,
                     Poisson = pmf_pois,
                     Dif_absoluta = abs(freq_rel - pmf_pois))
print(round(tabela, 5), row.names = FALSE)

cat(sprintf("Media simulada:     %.4f (teorica: %.4f)\n", mean(y_sim), lambda))
cat(sprintf("Variancia simulada: %.4f (teorica: %.4f)\n", var(y_sim), lambda))
cat(sprintf("Maior |freq. relativa - Poisson|: %.5f\n",
            max(tabela$Dif_absoluta)))

tv_sim <- (sum(tabela$Dif_absoluta) +
             ppois(max(y_sim), lambda, lower.tail = FALSE)) / 2
cat(sprintf("Distancia de variacao total (simulacao x Poisson): %.5f\n", tv_sim))

## Grafico 
grafico <- function() {
  plot(valores, freq_rel, type = "h", lwd = 10, lend = "butt",
       col = "gray70",
       ylim = c(0, 1.15 * max(freq_rel, pmf_pois)),
       xlab = "Numero de alertas criticos por dia (y)",
       ylab = "Frequencia relativa / Probabilidade",
       main = sprintf("Binomial simulada (%d dias) x PMF de Poisson", n_dias))
  points(valores, pmf_pois, pch = 19, col = "firebrick")
  legend("topright",
         legend = c("Frequencia relativa (Binomial)",
                    sprintf("PMF Poisson (lambda = %.4f)", lambda)),
         col = c("gray70", "firebrick"),
         lty = c(1, NA), lwd = c(8, NA), pch = c(NA, 19), bty = "n")
}

png("questao2_grafico.png", width = 2400, height = 1500, res = 300)
grafico()
invisible(dev.off())

if (interactive()) grafico()
