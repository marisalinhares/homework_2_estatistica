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
