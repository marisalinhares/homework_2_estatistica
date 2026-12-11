## Item 2: 
momentos <- data.frame(
  Medida   = c("E[Y]", "Var(Y)"),
  Binomial = c(N * p_alerta, N * p_alerta * (1 - p_alerta)),
  Poisson  = c(lambda, lambda)
)
momentos$Dif_absoluta <- abs(momentos$Binomial - momentos$Poisson)
momentos$Dif_relativa <- momentos$Dif_absoluta / momentos$Binomial
print(momentos, digits = 10, row.names = FALSE)

## Comparacao teorica entre as PMFs 
# A massa de probabilidade acima de y = 50 e desprezivel para este lambda.
y <- 0:50
dif <- abs(dbinom(y, N, p_alerta) - dpois(y, lambda))
cat(sprintf("Maior diferenca entre as PMFs: %.3e\n", max(dif)))
cat(sprintf("Distancia de variacao total:   %.3e\n", sum(dif) / 2))
cat(sprintf("Limite de Le Cam (N * p^2):    %.3e\n", N * p_alerta^2))
