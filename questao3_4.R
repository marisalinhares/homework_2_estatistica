   par(mfrow = c(1, 1),
    mar = c(4, 4, 2, 1))

# para rnorm( ):

hist(T_rnorm,
     breaks = seq(48, 76, by = 1),
     probability = TRUE,
     col = "lightgreen",
     border = "white",
     main = "Método rnorm",
     sub = "",
     xlab = "Temperatura da CPU (°C)",
     ylab = "Densidade",
     ylim = c(0, 0.14),
     xlim = c(48, 76),
     las = 1,
     cex.main = 0.9,
     cex.lab = 0.9,
     cex.axis = 0.8)

curve(dnorm(x, mean = media, sd = sigma),
      add = TRUE,
      col = "black",
      lwd = 1.4,
      n = 1000)

legend("topright",
       legend = "Normal teórica",
       col = "black",
       lwd = 1.4,
       cex = 0.7,
       seg.len = 1.5,
       bty = "n")



# para box-muller:

hist(T_bm,
     breaks = seq(48, 76, by = 1),
     probability = TRUE,
     col = "lightgreen",
     border = "white",
     main = "Método Box-Muller",
     sub = "",
     xlab = "Temperatura da CPU (°C)",
     ylab = "Densidade",
     ylim = c(0, 0.14),
     xlim = c(48, 76),
     las = 1,
     cex.main = 0.9,
     cex.lab = 0.9,
     cex.axis = 0.8)

curve(dnorm(x, mean = media, sd = sigma),
      add = TRUE,
      col = "black",
      lwd = 1.4,
      n = 1000)

legend("topright",
       legend = "Normal teórica",
       col = "black",
       lwd = 1.4,
       cex = 0.7,
       seg.len = 1.5,
       bty = "n")
