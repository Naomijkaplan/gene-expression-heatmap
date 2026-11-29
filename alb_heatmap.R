# Question: Is ALB expression higher in liver or lung tissue?
# Prediction: ALB expression will be higher in liver because liver cells make albumin.
alb_expression <- data.frame(
  tissue = c("Liver", "Lung"),
  median_ntpm = c(58723.4, 1.8)
)

print(alb_expression)
library(ggplot2)

ggplot(alb_expression, aes(x = tissue, y = "ALB", fill = median_ntpm)) +
  geom_tile() +
  geom_text(aes(label = median_ntpm)) +
  scale_fill_gradient(low = "white", high = "mediumpurple") +
  labs(x = "Tissue", y = "Gene", fill = "Median nTPM") +
  coord_fixed()
# Median ALB RNA expression was much higher in liver (58,723.4 nTPM)
# than in lung (1.8 nTPM), supporting my prediction.
gtex_expression <- read.delim(file.choose())
head(gtex_expression)
alb_gtex <- subset(
  gtex_expression,
  Gene.name == "ALB" & Tissue %in% c("liver", "lung"),
  select = c(Gene.name, Tissue, nTPM)
)

print(alb_gtex)
ggplot(alb_gtex, aes(x = Tissue, y = Gene.name, fill = nTPM)) +
  geom_tile() +
  geom_text(aes(label = nTPM)) +
  scale_fill_gradient(low = "white", high = "mediumpurple") +
  labs(x = "Tissue", y = "Gene", fill = "Mean nTPM") +
  coord_fixed()
two_gene_expression <- subset(
  gtex_expression,
  Gene.name %in% c("ALB", "INS") &
    Tissue %in% c("liver", "lung", "pancreas"),
  select = c(Gene.name, Tissue, nTPM)
)

print(two_gene_expression)

ggplot(two_gene_expression, aes(x = Tissue, y = Gene.name, fill = nTPM)) +
  geom_tile() +
  geom_text(aes(label = nTPM)) +
  scale_fill_gradient(
    low = "white",
    high = "mediumpurple",
    transform = "log10") + labs(x = "Tissue", y = "Gene", fill = "Mean nTPM") +
  coord_fixed()


