library(readxl)
data <- read_excel("datos_salud_actividad_fisica.xlsx", sheet="Datos")

str(data)
summary(data)

tabla1 <- table(data$actividad_fisica, data$calidad_sueno)
chisq.test(tabla1)

modelo_anova <- aov(glucosa_ayunas_mg_dl ~ actividad_fisica, data=data)
summary(modelo_anova)

modelo <- lm(glucosa_ayunas_mg_dl ~ circunferencia_abdominal_cm, data=data)
summary(modelo)