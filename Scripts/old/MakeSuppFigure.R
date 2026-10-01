#Make supplementary figure
library(png)
library(grid)
library(gridExtra)
library(tidyverse)
library(tiff)



img_SA <- readPNG(file.path("MakeFigures/Figure4Components/Density_Plot_Treatment_Social: PAO1 GFP-PAO1ΔlasRΔrhlR mCherry.png"))
img_SB <- readPNG(file.path("MakeFigures/Figure4Components/Density_Plot_Treatment_Social: Δssg GFP-ΔssgΔlasRΔrhlR mCherry.png"))
img_SC <- readPNG(file.path("MakeFigures/Figure4Components/Density_Plot_Treatment_Social: PAO1 GFP-ΔssgΔlasRΔrhlR mCherry.png"))
img_SD <- readPNG(file.path("MakeFigures/Figure4Components/Density_Plot_Treatment_Social: Δssg GFP-PAO1ΔlasRΔrhlR mCherry.png"))

img_SE <- readPNG(file.path("MakeFigures/Figure5Components/Density_Plot_Treatment_PK: PAO1 GFP-PAO1ΔlasRΔrhlR mCherry.png"))
img_SF <- readPNG(file.path("MakeFigures/Figure5Components/Density_Plot_Treatment_PK: Δssg GFP-ΔssgΔlasRΔrhlR mCherry.png"))
img_SG <- readPNG(file.path("MakeFigures/Figure5Components/Density_Plot_Treatment_PK: PAO1 GFP-ΔssgΔlasRΔrhlR mCherry.png"))
img_SH <- readPNG(file.path("MakeFigures/Figure5Components/Density_Plot_Treatment_PK: Δssg GFP-PAO1ΔlasRΔrhlR mCherry.png"))

Fig_SA <- arrangeGrob(
  grobs = list(rasterGrob(img_SA, interpolate = TRUE)),
  top = textGrob("A.", x = 0.05, y = 0.95, just = c("left", "top"), gp = gpar(fontsize = 14, fontface = "bold")),
  padding = unit(c(-0.5, -0.5, -0.5, -0.5), "lines")  # Add margins around the image
)
Fig_SB <- arrangeGrob(
  grobs = list(rasterGrob(img_SB, interpolate = TRUE)),
  top = textGrob("B.", x = 0.05, y = 0.95, just = c("left", "top"), gp = gpar(fontsize = 14, fontface = "bold")),
  padding = unit(c(-0.5, -0.5, -0.5, -0.5), "lines")
)
Fig_SC <- arrangeGrob(
  grobs = list(rasterGrob(img_SC, interpolate = TRUE)),
  top = textGrob("C.", x = 0.05, y = 0.95, just = c("left", "top"), gp = gpar(fontsize = 14, fontface = "bold")),
  padding = unit(c(-0.5, -0.5, -0.5, -0.5), "lines")
)
Fig_SD <- arrangeGrob(
  grobs = list(rasterGrob(img_SD, interpolate = TRUE)),
  top = textGrob("D.", x = 0.05, y = 0.95, just = c("left", "top"), gp = gpar(fontsize = 14, fontface = "bold")),
  padding = unit(c(-0.5, -0.5, -0.5, -0.5), "lines")
)
Fig_SE <- arrangeGrob(
  grobs = list(rasterGrob(img_SE, interpolate = TRUE)),
  top = textGrob("E.", x = 0.05, y = 0.95, just = c("left", "top"), gp = gpar(fontsize = 14, fontface = "bold")),
  padding = unit(c(-0.5, -0.5, -0.5, -0.5), "lines")
)
Fig_SF <- arrangeGrob(
  grobs = list(rasterGrob(img_SF, interpolate = TRUE)),
  top = textGrob("F.", x = 0.05, y = 0.95, just = c("left", "top"), gp = gpar(fontsize = 14, fontface = "bold")),
  padding = unit(c(-0.5, -0.5, -0.5, -0.5), "lines")
)
Fig_SG <- arrangeGrob(
  grobs = list(rasterGrob(img_SG, interpolate = TRUE)),
  top = textGrob("G.", x = 0.05, y = 0.95, just = c("left", "top"), gp = gpar(fontsize = 14, fontface = "bold")),
  padding = unit(c(-0.5, -0.5, -0.5, -0.5), "lines")
)
Fig_SH <- arrangeGrob(
  grobs = list(rasterGrob(img_SH, interpolate = TRUE)),
  top = textGrob("H.", x = 0.05, y = 0.95, just = c("left", "top"), gp = gpar(fontsize = 14, fontface = "bold")),
  padding = unit(c(-0.5, -0.5, -0.5, -0.5), "lines")
)



FigS <- grid.arrange(
  Fig_SA, Fig_SB, Fig_SC, Fig_SD,
  Fig_SE, Fig_SF, Fig_SG, Fig_SH,
  ncol = 4, nrow = 2,
  widths = unit(c(5, 5, 5,5), "in"),  # Adjust column widths for A-L
  heights = unit(c(5, 5), "in")  # Adjust row heights, with M larger
)

# Save the figure
ggsave("FiguresandstuffJuly2025/FigS1.png", plot = FigS, width = 20, height = 10, units = "in", dpi = 300, bg = "white")
