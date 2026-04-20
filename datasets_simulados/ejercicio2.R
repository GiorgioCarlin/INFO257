# Cargar datos
datos <- read.csv("C:\Users\giorg\INFO257\datasets_simulados\Grupo13.csv")

# Seleccionar variables numéricas
datos_num <- datos[, c("viajes", "distancia", "tiempo", "congestion")]

summary(datos_num)


boxplot(datos_num, main="Boxplot de variables", col="lightblue")


cor(datos_num)

pca_res <- prcomp(datos_num, scale = TRUE)
summary(pca_res)

pca_res$sdev^2

prop_var <- (pca_res$sdev^2) / sum(pca_res$sdev^2)
prop_var

plot(pca_res, type="l", main="Scree Plot")

biplot(pca_res, scale=0)