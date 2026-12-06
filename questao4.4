# QUESTÃO 4.4: Coeficiente de Determinação (R²) e Análise de Resíduos

resumo <- summary(modelo)
print(resumo)

r2 <- resumo$r.squared
residuos <- residuals(modelo)
ajustados <- fitted(modelo)

cat("Coeficiente de determinação (R²):", r2, "\n")
cat("Erro padrão residual:", resumo$sigma, "°C\n")

# Painel gráfico dos resíduos (2x2)
par(mfrow = c(2, 2), mar = c(4, 4, 2.5, 1))

# 1. Resíduos vs Valores Ajustados
plot(ajustados, residuos, pch = 16, col = "steelblue",
     main = "Resíduos vs. Ajustados",
     xlab = "Temperatura ajustada (°C)", ylab = "Resíduos (°C)", las = 1)
abline(h = 0, col = "red", lty = 2, lwd = 1.5)

# 2. Resíduos vs X
plot(X, residuos, pch = 16, col = "steelblue",
     main = "Resíduos vs. X",
     xlab = "Requisições (X)", ylab = "Resíduos (°C)", las = 1)
abline(h = 0, col = "red", lty = 2, lwd = 1.5)

# 3. Histograma dos resíduos
hist(residuos, probability = TRUE, col = "lightgreen", border = "white",
     main = "Histograma dos Resíduos", xlab = "Resíduos (°C)", ylab = "Densidade", las = 1)
curve(dnorm(x, mean = 0, sd = sd(residuos)), add = TRUE, col = "black", lwd = 1.5)

# 4. Q-Q Plot Normal
qqnorm(residuos, pch = 16, col = "steelblue",
       main = "Q-Q Plot dos Resíduos", xlab = "Quantis teóricos", ylab = "Quantis amostrais", las = 1)
qqline(residuos, col = "red", lwd = 1.5)

par(mfrow = c(1, 1))
