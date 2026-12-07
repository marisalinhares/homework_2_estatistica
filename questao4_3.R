# QUESTÃO 4.3: Regressão Linear Simples (OLS)

modelo <- lm(T_cpu ~ X)

beta0 <- coef(modelo)[1]
beta1 <- coef(modelo)[2]

cat("Intercepto (beta_0):", beta0, "\n")
cat("Inclinação (beta_1):", beta1, "\n")

# Gráfico de dispersão com a reta OLS ajustada
plot(
  X, T_cpu,
  pch = 16,
  col = "steelblue",
  main = "Regressão Linear Simples: Temperatura (T) vs. Requisições (X)",
  xlab = "Requisições com processamento adicional (X)",
  ylab = "Temperatura da CPU (°C)",
  las = 1
)
abline(modelo, col = "red", lwd = 2)
legend(
  "topright",
  legend = sprintf("Reta OLS: T = %.2f + (%.3f)X", beta0, beta1),
  col = "red",
  lwd = 2,
  bty = "n"
)
