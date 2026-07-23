# Libraries
library(readr)      
library(dplyr)      
library(tidyr)      
library(ggplot2)    
library(viridis)    
library(tibble)

#Directory Setup and load inputs
data_file <- "FBXO7IP_PI31_noPRR.csv" 
df <- read_csv(data_file)

#Define Columns and Genes to plot
log2fc_col_1 <- "log2FC_FULL"
pval_col_1   <- "q.val_FULL" 
log2fc_col_2 <- "log2FC_FP"
pval_col_2   <- "q.val_FP" 
log2fc_col_3 <- "log2FC_noF1"
pval_col_3   <- "q.val_noF1" 

genes_to_plot <- c(
  "FBXO7","PSMF1","PSMA1","PSMA2","PSMA3","PSMA4","PSMA5","PSMA6","PSMA7",
  "PSMB1","PSMB2","PSMB3","PSMB4","PSMB5","PSMB6","PSMB7","PSMC1","PSMC2","PSMC3",
  "PSMC4","PSMC5","PSMC6","PSMD1","PSMD11","PSMD12","PSMD13","PSMD14","PSMD2",
  "PSMD3","PSMD4","PSMD6","PSMD7","PSMD8","PSMD9","USP14","UCHL5","TXNL1","RAD23B",
  "UBQLN1","UBC","UBE3C","PSME1","PSME2","PSME3","PSME4","AKIRIN2","PSMG1","PSMG2",
  "PSMG3","PSMG4","CUL1","SKP1","RBX1","NEDD8","UBC","CAND1","CAND2","GPS1","COPS2",
  "COPS3","COPS4","COPS5","COPS6","COPS7A","COPS7B","COPS8"
)

unique_genes_order <- unique(genes_to_plot)

df_dot_plot <- df %>%
  filter(Gene.Symbol %in% unique_genes_order) %>%
  select(Gene.Symbol, 
         all_of(c(log2fc_col_1, pval_col_1, 
                  log2fc_col_2, pval_col_2, 
                  log2fc_col_3, pval_col_3))) %>%
  pivot_longer(
    cols = -Gene.Symbol,
    names_to = c(".value", "Group"),
    names_pattern = "(log2FC|q.val)_(.*)" 
  ) 

existing_genes <- unique_genes_order[unique_genes_order %in% df_dot_plot$Gene.Symbol]
df_dot_plot$Gene.Symbol <- factor(df_dot_plot$Gene.Symbol, levels = rev(existing_genes))

group_order <- c("FULL", "noF1", "FP")
df_dot_plot$Group <- factor(df_dot_plot$Group, levels = group_order)

#Generate the Dot Heatmap
p <- ggplot(df_dot_plot, aes(x = Group, y = Gene.Symbol)) +
  geom_point(
    aes(size = q.val, fill = log2FC), 
    shape = 21, 
    color = "black", 
    stroke = 0.5      
  ) +
  
  #Color Scale of bubbles: viridis Magma
  scale_fill_viridis_c(
    option = "magma",
    name = expression(log[2]~FC),
    limits = c(-max(abs(df_dot_plot$log2FC), na.rm = TRUE),  
      max(abs(df_dot_plot$log2FC), na.rm = TRUE))  # Optional: trims the extreme black/white ends for better visibility
  ) +
  
  scale_size_continuous(
    range = c(2, 10), 
    name = "q-value",
  ) +
  
  #Theme black outlines
  theme_minimal(base_size = 12) +
  theme(
    axis.text.x = element_text(angle = 45, hjust = 1, face = "bold", color = "black"),
    axis.text.y = element_text(face = "italic", color = "black"),
    axis.title = element_text(size = 14, face = "bold"),
    panel.grid.major = element_line(color = "#e0e0e0", linewidth = 0.5),
    panel.border = element_rect(color = "black", fill = NA, linewidth = 1),
    plot.title = element_text(hjust = 0.5, face = "bold"),
    legend.key.height = unit(1, "cm")
  ) +
  labs(
    x = "Comparison Group", 
    y = "Gene Symbol",
    title = "Magma Dot Plot: Differential Abundance"
  )

# View the plot and save output
print(p)
ggsave("dot_heatmap_magma_V2.pdf", p, width = 4, height = 18)
ggsave("dot_heatmap_magma_V2.eps", p, width = 4, height = 18, device = "eps")

