# QUESTÃO 4.2: Dispersão e Correlação Linear de Pearson

r_pearson <- cor(X, T_cpu, method = "pearson")
cat("Coeficiente de correlação de Pearson (r):", r_pearson, "\n")

# Teste de significância da correlação (opcional, útil para interpretar)
print(cor.test(X, T_cpu))

# Gráfico de dispersão
par(mfrow = c(1, 1), mar = c(4.5, 4.5, 3, 1.5))
plot(
  X, T_cpu,
  pch = 16,
  col = "steelblue",
  main = "Dispersão: Temperatura da CPU (T) vs. Requisições (X)",
  xlab = "Requisições com processamento adicional (X)",
  ylab = "Temperatura da CPU (°C)",
  las = 1
)
