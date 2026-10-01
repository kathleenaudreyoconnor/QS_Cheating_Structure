library(png)
library(grid)
library(gridExtra)
library(tidyverse)
library(tiff)


#Make Figure 1
# Load the images
img_1A <- readTIFF("MakeFigures/Figure1Components/pao1_rep2_image2.tif")
img_1B <- readTIFF("MakeFigures/Figure1Components/ssg_rep2_image2.tif")
img_1C <- readTIFF("MakeFigures/Figure1Components/pao1mCmono_bsa_rep1_image2.tif")
img_1D <- readTIFF("MakeFigures/Figure1Components/ssgmCmono_bsa_rep1_image1.tif")
img_1E <- readTIFF("MakeFigures/Figure1Components/PAO1_rep3_image2.tif")
img_1F <- readTIFF("MakeFigures/Figure1Components/ssg_rep2_image2 2.tif")
img_1G <- readTIFF("MakeFigures/Figure1Components/5050mix_rep3_image1.tif")
img_1H <- readPNG(file.path("MakeFigures/Figure1Components/Density_Plot_Treatment_Asocial: PAO1 GFP-PAO1 mCherry.png"))
img_1I <- readPNG(file.path("MakeFigures/Figure1Components/Density_Plot_Treatment_Asocial: Δssg GFP-Δssg mCherry.png"))
img_1J <- readPNG(file.path("MakeFigures/Figure1Components/Density_Plot_Treatment_Asocial: PAO1 GFP-Δssg mCherry.png"))
img_1K <- readPNG(file.path("asocial_controls_boxplot.png"))


# Create labeled graphical objects (grobs) for each image with margins
Fig_1A <- arrangeGrob(
  grobs = list(rasterGrob(img_1A, interpolate = TRUE)),
  top = textGrob("A.", x = 0.05, y = 0.95, just = c("left", "top"), gp = gpar(fontsize = 14, fontface = "bold")),
  padding = unit(c(-0.5, -0.5, -0.5, -0.5), "lines")  # Add margins around the image
)
Fig_1B <- arrangeGrob(
  grobs = list(rasterGrob(img_1B, interpolate = TRUE)),
  top = textGrob("B.", x = 0.05, y = 0.95, just = c("left", "top"), gp = gpar(fontsize = 14, fontface = "bold")),
  padding = unit(c(-0.5, -0.5, -0.5, -0.5), "lines")
)
Fig_1C <- arrangeGrob(
  grobs = list(rasterGrob(img_1C, interpolate = TRUE)),
  top = textGrob("C.", x = 0.05, y = 0.95, just = c("left", "top"), gp = gpar(fontsize = 14, fontface = "bold")),
  padding = unit(c(-0.5, -0.5, -0.5, -0.5), "lines")
)
Fig_1D <- arrangeGrob(
  grobs = list(rasterGrob(img_1D, interpolate = TRUE)),
  top = textGrob("D.", x = 0.05, y = 0.95, just = c("left", "top"), gp = gpar(fontsize = 14, fontface = "bold")),
  padding = unit(c(-0.5, -0.5, -0.5, -0.5), "lines")
)
Fig_1E <- arrangeGrob(
  grobs = list(rasterGrob(img_1E, interpolate = TRUE)),
  top = textGrob("E.", x = 0.05, y = 0.95, just = c("left", "top"), gp = gpar(fontsize = 14, fontface = "bold")),
  padding = unit(c(-0.5, -0.5, -0.5, -0.5), "lines")
)
Fig_1F <- arrangeGrob(
  grobs = list(rasterGrob(img_1F, interpolate = TRUE)),
  top = textGrob("F.", x = 0.05, y = 0.95, just = c("left", "top"), gp = gpar(fontsize = 14, fontface = "bold")),
  padding = unit(c(-0.5, -0.5, -0.5, -0.5), "lines")
)
Fig_1G <- arrangeGrob(
  grobs = list(rasterGrob(img_1G, interpolate = TRUE)),
  top = textGrob("G.", x = 0.05, y = 0.95, just = c("left", "top"), gp = gpar(fontsize = 14, fontface = "bold")),
  padding = unit(c(-0.5, -0.5, -0.5, -0.5), "lines")
)
Fig_1H <- arrangeGrob(
  grobs = list(rasterGrob(img_1H, interpolate = TRUE)),
  top = textGrob("H.", x = 0.05, y = 0.95, just = c("left", "top"), gp = gpar(fontsize = 14, fontface = "bold")),
  padding = unit(c(-0.5, -0.5, -0.5, -0.5), "lines")
)
Fig_1I <- arrangeGrob(
  grobs = list(rasterGrob(img_1I, interpolate = TRUE)),
  top = textGrob("I.", x = 0.05, y = 0.95, just = c("left", "top"), gp = gpar(fontsize = 14, fontface = "bold")),
  padding = unit(c(-0.5, -0.5, -0.5, -0.5), "lines")
)
Fig_1J <- arrangeGrob(
  grobs = list(rasterGrob(img_1J, interpolate = TRUE)),
  top = textGrob("J.", x = 0.05, y = 0.95, just = c("left", "top"), gp = gpar(fontsize = 14, fontface = "bold")),
  padding = unit(c(-0.5, -0.5, -0.5, -0.5), "lines")
)
Fig_1K <- arrangeGrob(
  grobs = list(rasterGrob(img_1K, interpolate = TRUE)),
  top = textGrob("K.", x = 0.05, y = 0.95, just = c("left", "top"), gp = gpar(fontsize = 14, fontface = "bold")),
  padding = unit(c(-0.5, -0.5, -0.5, -0.5), "lines")
)

# Arrange the images in a 2x3 grid with reduced space between rows
Fig1 <- grid.arrange(
  Fig_1A, Fig_1B, Fig_1C, Fig_1D, 
  Fig_1E,Fig_1F, Fig_1G, nullGrob(),
  Fig_1H, Fig_1I, Fig_1J, Fig_1K,
  ncol = 4, nrow = 3,
  widths = unit(c(5, 5, 5,5), "in"),  # Adjust column widths
  heights = unit(c(5, 5,5), "in"),  # Reduce space between rows
  padding = unit(c(0, 0, 0, 0), "in")  # Reduce padding around the plot
)

#save Fig 1
#ggsave("Fig1A-K.png", plot = Fig1, width = 20, height = 15, units = "in", dpi = 300, bg = "white")

#new as of 07/23/2025

row1 <- arrangeGrob(Fig_1A, Fig_1B, Fig_1C, Fig_1D, ncol = 4)

# Row 2: center 3 plots with spacing on both sides
row2 <- arrangeGrob(
  Fig_1E, Fig_1F, Fig_1G,
  ncol = 3,
  widths = unit(c(1, 1, 1), "null")
)

# Row 3: another centered 3
row3 <- arrangeGrob(
  Fig_1H, Fig_1I, Fig_1J,
  ncol = 3,
  widths = unit(c(1, 1, 1), "null")
)

# Row 4: center K by placing it in a 3-column layout with empty space
row4 <- arrangeGrob(
  nullGrob(), Fig_1K, nullGrob(),
  ncol = 3,
  widths = unit(c(0, 4, 0), "null")  # Makes K centered and larger
)

# Combine all rows into final figure
Fig1 <- grid.arrange(
  row1, row2, row3, row4,
  ncol = 1,
  heights = unit(c(5, 5, 5, 5), "in")
)

ggsave("Fig1_test.png", plot = Fig1, width = 20, height = 20, units = "in", dpi = 300, bg = "white")


#Make Figure 2
# Load the images
img_2A <- readTIFF("MakeFigures/Figure2Components/pao1gfpmC_rep1_image1.tif")
img_2B <- readTIFF("MakeFigures/Figure2Components/ssggfpmC_rep2_image1.tif")
img_2C <- readTIFF("MakeFigures/Figure2Components/5050pao1gfp-ssgmC_rep1_image2.tif")
img_2D <- readPNG(file.path("MakeFigures/Figure2Components/Density_Plot_Treatment_Social: PAO1 GFP-PAO1 mCherry.png"))
img_2E <- readPNG(file.path("MakeFigures/Figure2Components/Density_Plot_Treatment_Social: Δssg GFP-Δssg mCherry.png"))
img_2F <- readPNG(file.path("MakeFigures/Figure2Components/Density_Plot_Treatment_Social: PAO1 GFP-Δssg mCherry.png"))
img_2G <- readPNG(file.path("FiguresandstuffJuly2025/social_controls_boxplot.png"))


# Create labeled graphical objects (grobs) for each image with margins
Fig_2A <- arrangeGrob(
  grobs = list(rasterGrob(img_2A, interpolate = TRUE)),
  top = textGrob("A.", x = 0.05, y = 0.95, just = c("left", "top"), gp = gpar(fontsize = 14, fontface = "bold")),
  padding = unit(c(-0.5, -0.5, -0.5, -0.5), "lines")  # Add margins around the image
)
Fig_2B <- arrangeGrob(
  grobs = list(rasterGrob(img_2B, interpolate = TRUE)),
  top = textGrob("B.", x = 0.05, y = 0.95, just = c("left", "top"), gp = gpar(fontsize = 14, fontface = "bold")),
  padding = unit(c(-0.5, -0.5, -0.5, -0.5), "lines")
)
Fig_2C <- arrangeGrob(
  grobs = list(rasterGrob(img_2C, interpolate = TRUE)),
  top = textGrob("C.", x = 0.05, y = 0.95, just = c("left", "top"), gp = gpar(fontsize = 14, fontface = "bold")),
  padding = unit(c(-0.5, -0.5, -0.5, -0.5), "lines")
)
Fig_2D <- arrangeGrob(
  grobs = list(rasterGrob(img_2D, interpolate = TRUE)),
  top = textGrob("D.", x = 0.05, y = 0.95, just = c("left", "top"), gp = gpar(fontsize = 14, fontface = "bold")),
  padding = unit(c(-0.5, -0.5, -0.5, -0.5), "lines")
)
Fig_2E <- arrangeGrob(
  grobs = list(rasterGrob(img_2E, interpolate = TRUE)),
  top = textGrob("E.", x = 0.05, y = 0.95, just = c("left", "top"), gp = gpar(fontsize = 14, fontface = "bold")),
  padding = unit(c(-0.5, -0.5, -0.5, -0.5), "lines")
)
Fig_2F <- arrangeGrob(
  grobs = list(rasterGrob(img_2F, interpolate = TRUE)),
  top = textGrob("F.", x = 0.05, y = 0.95, just = c("left", "top"), gp = gpar(fontsize = 14, fontface = "bold")),
  padding = unit(c(-0.5, -0.5, -0.5, -0.5), "lines")
)
Fig_2G <- arrangeGrob(
  grobs = list(rasterGrob(img_2G, interpolate = TRUE)),
  top = textGrob("G.", x = 0.05, y = 0.95, just = c("left", "top"), gp = gpar(fontsize = 14, fontface = "bold")),
  padding = unit(c(-0.5, -0.5, -0.5, -0.5), "lines")
)


row1 <- arrangeGrob(Fig_2A, Fig_2B, Fig_2C, ncol = 3)

# Row 2: center 3 plots with spacing on both sides
row2 <- arrangeGrob(Fig_2D, Fig_2E, Fig_2F, ncol = 3)

# Row 3: another centered 3
row3 <- arrangeGrob(
  Fig_2G,
  ncol = 1,
  widths = unit(3, "null")
)

Fig2 <- grid.arrange(
  row1, row2, row3,
  ncol = 1,
  heights = unit(c(5, 5, 5), "in")
)


#save Fig 1
ggsave("FiguresandstuffJuly2025/Fig2A-G.png", plot = Fig2, width = 15, height = 15, units = "in", dpi = 300, bg = "white")

#Make Figure 3
# Load the images
img_3A <- readTIFF("MakeFigures/Figure3Components/pao150-50lasRrhlR_rep3_image1.tif")
img_3B <- readTIFF("MakeFigures/Figure3Components/ssg50-50lasRrhlRssg_rep2_image1.tif")
img_3C <- readTIFF("MakeFigures/Figure3Components/pao150-50lasRrhlRssg_rep3_image1.tif")
img_3D <- readTIFF("MakeFigures/Figure3Components/ssg50-50lasRrhlR_rep2_image1.tif")
img_3E <- readPNG(file.path("MakeFigures/Figure3Components/Density_Plot_Treatment_Asocial: PAO1 GFP-PAO1ΔlasRΔrhlR mCherry.png"))
img_3F <- readPNG(file.path("MakeFigures/Figure3Components/Density_Plot_Treatment_Asocial: Δssg GFP-ΔssgΔlasRΔrhlR mCherry.png"))
img_3G <- readPNG(file.path("MakeFigures/Figure3Components/Density_Plot_Treatment_Asocial: PAO1 GFP-ΔssgΔlasRΔrhlR mCherry.png"))
img_3H <- readPNG(file.path("MakeFigures/Figure3Components/Density_Plot_Treatment_Asocial: Δssg GFP-ΔssgΔlasRΔrhlR mCherry.png"))
img_3I <- readPNG(file.path("FiguresandstuffJuly2025/asocial_cheats_boxplot.png"))


# Create labeled graphical objects (grobs) for each image with margins
Fig_3A <- arrangeGrob(
  grobs = list(rasterGrob(img_3A, interpolate = TRUE)),
  top = textGrob("A.", x = 0.05, y = 0.95, just = c("left", "top"), gp = gpar(fontsize = 14, fontface = "bold")),
  padding = unit(c(-0.5, -0.5, -0.5, -0.5), "lines")  # Add margins around the image
)
Fig_3B <- arrangeGrob(
  grobs = list(rasterGrob(img_3B, interpolate = TRUE)),
  top = textGrob("B.", x = 0.05, y = 0.95, just = c("left", "top"), gp = gpar(fontsize = 14, fontface = "bold")),
  padding = unit(c(-0.5, -0.5, -0.5, -0.5), "lines")
)
Fig_3C <- arrangeGrob(
  grobs = list(rasterGrob(img_3C, interpolate = TRUE)),
  top = textGrob("C.", x = 0.05, y = 0.95, just = c("left", "top"), gp = gpar(fontsize = 14, fontface = "bold")),
  padding = unit(c(-0.5, -0.5, -0.5, -0.5), "lines")
)
Fig_3D <- arrangeGrob(
  grobs = list(rasterGrob(img_3D, interpolate = TRUE)),
  top = textGrob("D.", x = 0.05, y = 0.95, just = c("left", "top"), gp = gpar(fontsize = 14, fontface = "bold")),
  padding = unit(c(-0.5, -0.5, -0.5, -0.5), "lines")
)
Fig_3E <- arrangeGrob(
  grobs = list(rasterGrob(img_3E, interpolate = TRUE)),
  top = textGrob("E.", x = 0.05, y = 0.95, just = c("left", "top"), gp = gpar(fontsize = 14, fontface = "bold")),
  padding = unit(c(-0.5, -0.5, -0.5, -0.5), "lines")
)
Fig_3F <- arrangeGrob(
  grobs = list(rasterGrob(img_3F, interpolate = TRUE)),
  top = textGrob("F.", x = 0.05, y = 0.95, just = c("left", "top"), gp = gpar(fontsize = 14, fontface = "bold")),
  padding = unit(c(-0.5, -0.5, -0.5, -0.5), "lines")
)
Fig_3G <- arrangeGrob(
  grobs = list(rasterGrob(img_3G, interpolate = TRUE)),
  top = textGrob("G.", x = 0.05, y = 0.95, just = c("left", "top"), gp = gpar(fontsize = 14, fontface = "bold")),
  padding = unit(c(-0.5, -0.5, -0.5, -0.5), "lines")
)
Fig_3H <- arrangeGrob(
  grobs = list(rasterGrob(img_3H, interpolate = TRUE)),
  top = textGrob("H.", x = 0.05, y = 0.95, just = c("left", "top"), gp = gpar(fontsize = 14, fontface = "bold")),
  padding = unit(c(-0.5, -0.5, -0.5, -0.5), "lines")
)
Fig_3I <- arrangeGrob(
  grobs = list(rasterGrob(img_3I, interpolate = TRUE)),
  top = textGrob("I.", x = 0.05, y = 0.95, just = c("left", "top"), gp = gpar(fontsize = 14, fontface = "bold")),
  padding = unit(c(-0.5, -0.5, -0.5, -0.5), "lines")
)


# Arrange the images in a 2x3 grid with reduced space between rows
row1 <- arrangeGrob(Fig_3A, Fig_3B, Fig_3C, Fig_3D, ncol = 4)

# Row 2: center 3 plots with spacing on both sides
row2 <- arrangeGrob(Fig_3E, Fig_3F, Fig_3G, Fig_3H, ncol = 4)

# Row 3: another centered 3
row3 <- arrangeGrob(
  Fig_3I,
  ncol = 1,
  widths = unit(3, "null")
)

Fig3 <- grid.arrange(
  row1, row2, row3,
  ncol = 1,
  heights = unit(c(5, 5, 5), "in")
)
#save Fig 1
ggsave("Fig3A-I.png", plot = Fig3, width = 20, height = 15, units = "in", dpi = 300, bg = "white")


#Make Figure 4
# Load the images
img_4A <- readTIFF("MakeFigures/Figure4Components/pao1_rep1_image2.tif")
img_4B <- readTIFF("MakeFigures/Figure4Components/ssg_rep3_image2.tif")
img_4C <- readTIFF("MakeFigures/Figure4Components/lasRrhlRmC_rep1_image2.tif")
img_4D <- readTIFF("MakeFigures/Figure4Components/lasRrhlRssgmC_rep1_image2.tif")
img_4E <- readPNG(file.path("MakeFigures/Figure4Components/pktitationbargraph_08232023.png"))
img_4F <- readTIFF("MakeFigures/Figure4Components/pao1gfp50-50lasRrhlRmC-bsa1caa0.05_rep1_image2.tif")
img_4G <- readTIFF("MakeFigures/Figure4Components/ssggfp50-50lasRrhlRssgmC-bsa1caa0.05_rep1_image2.tif")
img_4H <- readTIFF("MakeFigures/Figure4Components/pao1gfp50-50lasRrhlRssg-bsa1caa0.05_rep2_image2.tif")
img_4I <- readTIFF("MakeFigures/Figure4Components/ssggfp50-50lasRrhlRmC-bsa1caa0.05_rep3_image1.tif")
img_4J <- readPNG(file.path("FiguresandstuffJuly2025/social_cheats_boxplot.png"))
img_4K <- readTIFF("MakeFigures/Figure5Components/pao1gfp50-50lasRrhlRmC-pk0.5_rep3_image1.tif")
img_4L <- readTIFF("MakeFigures/Figure5Components/ssggfp50-50lasRrhlRssgmC-pk0.5_rep2_image1.tif")
img_4M <- readTIFF("MakeFigures/Figure5Components/pao1gfp50-50lasRrhlRssg-pk0.,5_rep2_image1.tif")
img_4N <- readTIFF("MakeFigures/Figure5Components/ssggfp50-50lasRrhlRmC-pk0.5_rep2_image1.tif")
img_4O <- readPNG(file.path("boxplotsFeb2025/pk_cheats_boxplot.png"))


# Create labeled graphical objects (grobs) for each image with margins
Fig_4A <- arrangeGrob(
  grobs = list(rasterGrob(img_4A, interpolate = TRUE)),
  top = textGrob("A.", x = 0.05, y = 0.95, just = c("left", "top"), gp = gpar(fontsize = 14, fontface = "bold")),
  padding = unit(c(-0.5, -0.5, -0.5, -0.5), "lines")  # Add margins around the image
)
Fig_4B <- arrangeGrob(
  grobs = list(rasterGrob(img_4B, interpolate = TRUE)),
  top = textGrob("B.", x = 0.05, y = 0.95, just = c("left", "top"), gp = gpar(fontsize = 14, fontface = "bold")),
  padding = unit(c(-0.5, -0.5, -0.5, -0.5), "lines")
)
Fig_4C <- arrangeGrob(
  grobs = list(rasterGrob(img_4C, interpolate = TRUE)),
  top = textGrob("C.", x = 0.05, y = 0.95, just = c("left", "top"), gp = gpar(fontsize = 14, fontface = "bold")),
  padding = unit(c(-0.5, -0.5, -0.5, -0.5), "lines")
)
Fig_4D <- arrangeGrob(
  grobs = list(rasterGrob(img_4D, interpolate = TRUE)),
  top = textGrob("D.", x = 0.05, y = 0.95, just = c("left", "top"), gp = gpar(fontsize = 14, fontface = "bold")),
  padding = unit(c(-0.5, -0.5, -0.5, -0.5), "lines")
)
Fig_4E <- arrangeGrob(
  grobs = list(rasterGrob(img_4E, interpolate = TRUE)),
  top = textGrob("E.", x = 0.05, y = 0.95, just = c("left", "top"), gp = gpar(fontsize = 14, fontface = "bold")),
  padding = unit(c(-0.5, -0.5, -0.5, -0.5), "lines")
)
Fig_4F <- arrangeGrob(
  grobs = list(rasterGrob(img_4F, interpolate = TRUE)),
  top = textGrob("F.", x = 0.05, y = 0.95, just = c("left", "top"), gp = gpar(fontsize = 14, fontface = "bold")),
  padding = unit(c(-0.5, -0.5, -0.5, -0.5), "lines")
)
Fig_4G <- arrangeGrob(
  grobs = list(rasterGrob(img_4G, interpolate = TRUE)),
  top = textGrob("G.", x = 0.05, y = 0.95, just = c("left", "top"), gp = gpar(fontsize = 14, fontface = "bold")),
  padding = unit(c(-0.5, -0.5, -0.5, -0.5), "lines")
)
Fig_4H <- arrangeGrob(
  grobs = list(rasterGrob(img_4H, interpolate = TRUE)),
  top = textGrob("H.", x = 0.05, y = 0.95, just = c("left", "top"), gp = gpar(fontsize = 14, fontface = "bold")),
  padding = unit(c(-0.5, -0.5, -0.5, -0.5), "lines")
)
Fig_4I <- arrangeGrob(
  grobs = list(rasterGrob(img_4I, interpolate = TRUE)),
  top = textGrob("I.", x = 0.05, y = 0.95, just = c("left", "top"), gp = gpar(fontsize = 14, fontface = "bold")),
  padding = unit(c(-0.5, -0.5, -0.5, -0.5), "lines")
)
Fig_4J <- arrangeGrob(
  grobs = list(rasterGrob(img_4J, interpolate = TRUE)),
  top = textGrob("J.", x = 0.05, y = 0.95, just = c("left", "top"), gp = gpar(fontsize = 14, fontface = "bold")),
  padding = unit(c(-0.5, -0.5, -0.5, -0.5), "lines")
)
Fig_4K <- arrangeGrob(
  grobs = list(rasterGrob(img_4K, interpolate = TRUE)),
  top = textGrob("K.", x = 0.05, y = 0.95, just = c("left", "top"), gp = gpar(fontsize = 14, fontface = "bold")),
  padding = unit(c(-0.5, -0.5, -0.5, -0.5), "lines")
)
Fig_4L <- arrangeGrob(
  grobs = list(rasterGrob(img_4L, interpolate = TRUE)),
  top = textGrob("L.", x = 0.05, y = 0.95, just = c("left", "top"), gp = gpar(fontsize = 14, fontface = "bold")),
  padding = unit(c(-0.5, -0.5, -0.5, -0.5), "lines")
)
Fig_4M <- arrangeGrob(
  grobs = list(rasterGrob(img_4M, interpolate = TRUE)),
  top = textGrob("M.", x = 0.05, y = 0.95, just = c("left", "top"), gp = gpar(fontsize = 14, fontface = "bold")),
  padding = unit(c(-0.5, -0.5, -0.5, -0.5), "lines")
)
Fig_4N <- arrangeGrob(
  grobs = list(rasterGrob(img_4N, interpolate = TRUE)),
  top = textGrob("N.", x = 0.05, y = 0.95, just = c("left", "top"), gp = gpar(fontsize = 14, fontface = "bold")),
  padding = unit(c(-0.5, -0.5, -0.5, -0.5), "lines")
)
Fig_4O <- arrangeGrob(
  grobs = list(rasterGrob(img_4O, interpolate = TRUE)),
  top = textGrob("O.", x = 0.05, y = 0.95, just = c("left", "top"), gp = gpar(fontsize = 14, fontface = "bold")),
  padding = unit(c(-0.5, -0.5, -0.5, -0.5), "lines")
)


row1 <- arrangeGrob(Fig_4A, Fig_4B, Fig_4C, Fig_4D, ncol = 4)

# Row 2: center 3 plots with spacing on both sides
row2 <- arrangeGrob(
  Fig_4E,
  ncol = 1,
  widths = unit(c(4), "null")
)

# Row 3: another centered 3
row3 <- arrangeGrob(
  Fig_4F, Fig_4G, Fig_4H, Fig_4I,
  ncol = 4,
  widths = unit(c(1, 1, 1,1), "null")
)

row4 <- arrangeGrob(
  Fig_4J,
  ncol = 1,
  widths = unit(c(4), "null")
)

# Row 5
row5 <- arrangeGrob(
  Fig_4K, Fig_4L, Fig_4M,Fig_4N,
  ncol = 4,
  widths = unit(c(1, 1, 1,1), "null") 
)

row6 <- arrangeGrob(
  Fig_4O,
  ncol = 1,
  widths = unit(c(4), "null")  
)

# Combine all rows into final figure
Fig4 <- grid.arrange(
  row1, row2, row3, row4, row5, row6,
  ncol = 1,
  heights = unit(c(5, 5, 5, 5, 5, 5), "in")
)


#save Fig 1
ggsave("Fig4A-O.png", plot = Fig4, width = 25, height = 30, units = "in", dpi = 300, bg = "white")




#Make Figure 5
# Load the images
img_5A <- readTIFF("MakeFigures/Figure6Components/pao1gfp100-1lasRrhlRmC-bsa1caa0.05_rep2_image2.tif")
img_5B <- readTIFF("MakeFigures/Figure6Components/pao1gfp10-1lasRrhlRmC-bsa1caa0.05_rep2_image1.tif")
img_5C <- readTIFF("MakeFigures/Figure6Components/pao1gfp50-50lasRrhlRmC-bsa1caa0.05_rep3_image1.tif")

img_5D <- readTIFF("MakeFigures/Figure6Components/ssggfp100-1lasRrhlRssgmC-bsa1caa0.05_rep2_image2.tif")
img_5E <- readTIFF("MakeFigures/Figure6Components/ssggfp10-1lasRrhlRssgmC-bsa1caa0.05_rep1_image1.tif")
img_5F <- readTIFF("MakeFigures/Figure6Components/ssggfp50-50lasRrhlRssgmC-bsa1caa0.05_rep3_image1.tif")

img_5G <- readTIFF("MakeFigures/Figure6Components/pao1gfp100-1lasRrhlRssg-bsa1caa0.05_rep2_image2.tif")
img_5H <- readTIFF("MakeFigures/Figure6Components/pao1gfp10-1lasRrhlRssg-bsa1caa0.05_rep3_image1.tif")
img_5I <- readTIFF("MakeFigures/Figure6Components/pao1gfp50-50lasRrhlRssg-bsa1caa0.05_rep2_image2.tif")

img_5J <- readTIFF("MakeFigures/Figure6Components/ssggfp100-1lasRrhlRmC-bsa1caa0.05_rep3_image1.tif")
img_5K <- readTIFF("MakeFigures/Figure6Components/ssggfp10-1lasRrhlRmC-bsa1caa0.05_rep2_image2.tif")
img_5L <- readTIFF("MakeFigures/Figure6Components/ssggfp50-50lasRrhlRmC-bsa1caa0.05_rep3_image1.tif")

img_5M <- readPNG(file.path("MakeFigures/Figure6Components/cheaterfitnesvsstarting.png"))


# Create labeled graphical objects (grobs) for each image with margins
Fig_5A <- arrangeGrob(
  grobs = list(rasterGrob(img_5A, interpolate = TRUE)),
  top = textGrob("A.", x = 0.05, y = 0.95, just = c("left", "top"), gp = gpar(fontsize = 14, fontface = "bold")),
  padding = unit(c(-0.5, -0.5, -0.5, -0.5), "lines")  # Add margins around the image
)
Fig_5B <- arrangeGrob(
  grobs = list(rasterGrob(img_5B, interpolate = TRUE)),
  top = textGrob("B.", x = 0.05, y = 0.95, just = c("left", "top"), gp = gpar(fontsize = 14, fontface = "bold")),
  padding = unit(c(-0.5, -0.5, -0.5, -0.5), "lines")
)
Fig_5C <- arrangeGrob(
  grobs = list(rasterGrob(img_5C, interpolate = TRUE)),
  top = textGrob("C.", x = 0.05, y = 0.95, just = c("left", "top"), gp = gpar(fontsize = 14, fontface = "bold")),
  padding = unit(c(-0.5, -0.5, -0.5, -0.5), "lines")
)
Fig_5D <- arrangeGrob(
  grobs = list(rasterGrob(img_5D, interpolate = TRUE)),
  top = textGrob("D.", x = 0.05, y = 0.95, just = c("left", "top"), gp = gpar(fontsize = 14, fontface = "bold")),
  padding = unit(c(-0.5, -0.5, -0.5, -0.5), "lines")
)
Fig_5E <- arrangeGrob(
  grobs = list(rasterGrob(img_5E, interpolate = TRUE)),
  top = textGrob("E.", x = 0.05, y = 0.95, just = c("left", "top"), gp = gpar(fontsize = 14, fontface = "bold")),
  padding = unit(c(-0.5, -0.5, -0.5, -0.5), "lines")
)
Fig_5F <- arrangeGrob(
  grobs = list(rasterGrob(img_5F, interpolate = TRUE)),
  top = textGrob("F.", x = 0.05, y = 0.95, just = c("left", "top"), gp = gpar(fontsize = 14, fontface = "bold")),
  padding = unit(c(-0.5, -0.5, -0.5, -0.5), "lines")
)
Fig_5G <- arrangeGrob(
  grobs = list(rasterGrob(img_5G, interpolate = TRUE)),
  top = textGrob("G.", x = 0.05, y = 0.95, just = c("left", "top"), gp = gpar(fontsize = 14, fontface = "bold")),
  padding = unit(c(-0.5, -0.5, -0.5, -0.5), "lines")
)
Fig_5H <- arrangeGrob(
  grobs = list(rasterGrob(img_5H, interpolate = TRUE)),
  top = textGrob("H.", x = 0.05, y = 0.95, just = c("left", "top"), gp = gpar(fontsize = 14, fontface = "bold")),
  padding = unit(c(-0.5, -0.5, -0.5, -0.5), "lines")
)
Fig_5I <- arrangeGrob(
  grobs = list(rasterGrob(img_5I, interpolate = TRUE)),
  top = textGrob("I.", x = 0.05, y = 0.95, just = c("left", "top"), gp = gpar(fontsize = 14, fontface = "bold")),
  padding = unit(c(-0.5, -0.5, -0.5, -0.5), "lines")
)
Fig_5J <- arrangeGrob(
  grobs = list(rasterGrob(img_5J, interpolate = TRUE)),
  top = textGrob("J.", x = 0.05, y = 0.95, just = c("left", "top"), gp = gpar(fontsize = 14, fontface = "bold")),
  padding = unit(c(-0.5, -0.5, -0.5, -0.5), "lines")
)
Fig_5K <- arrangeGrob(
  grobs = list(rasterGrob(img_5K, interpolate = TRUE)),
  top = textGrob("K.", x = 0.05, y = 0.95, just = c("left", "top"), gp = gpar(fontsize = 14, fontface = "bold")),
  padding = unit(c(-0.5, -0.5, -0.5, -0.5), "lines")
)
Fig_5L <- arrangeGrob(
  grobs = list(rasterGrob(img_5L, interpolate = TRUE)),
  top = textGrob("L.", x = 0.05, y = 0.95, just = c("left", "top"), gp = gpar(fontsize = 14, fontface = "bold")),
  padding = unit(c(-0.5, -0.5, -0.5, -0.5), "lines")
)
Fig_5M <- arrangeGrob(
  grobs = list(rasterGrob(img_5M, interpolate = TRUE)),
  top = textGrob("M.", x = 0.05, y = 0.95, just = c("left", "top"), gp = gpar(fontsize = 14, fontface = "bold")),
  padding = unit(c(-0.5, -0.5, -0.5, -0.5), "lines")
)


Fig5 <- grid.arrange(
  Fig_5A, Fig_5B, Fig_5C, 
  Fig_5D, Fig_5E, Fig_5F,
  Fig_5G, Fig_5H, Fig_5I, 
  Fig_5J, Fig_5K, Fig_5L,
  Fig_5M,
  layout_matrix = rbind(
    c(1, 2, 3),  # Row 1
    c(4, 5, 6),  # Row 2
    c(7, 8, 9),  # Row 3
    c(10, 11, 12),  # Row 4
    c(13, 13, 13)   # Row 5 (spans entire width)
  ),
  widths = unit(c(5, 5, 5), "in"),  # Adjust column widths for A-L
  heights = unit(c(5, 5, 5, 5, 10), "in")  # Adjust row heights, with M larger
)

# Save the figure
ggsave("Fig5A-M.png", plot = Fig5, width = 15, height = 30, units = "in", dpi = 300, bg = "white")



#Make Supplemental Figures
# Load the images
img_5E <- readPNG(file.path("MakeFigures/Figure5Components/Density_Plot_Treatment_PK: PAO1 GFP-PAO1ΔlasRΔrhlR mCherry.png"))
img_5F <- readPNG(file.path("MakeFigures/Figure5Components/Density_Plot_Treatment_PK: Δssg GFP-ΔssgΔlasRΔrhlR mCherry.png"))
img_5G <- readPNG(file.path("MakeFigures/Figure5Components/Density_Plot_Treatment_PK: PAO1 GFP-ΔssgΔlasRΔrhlR mCherry.png"))
img_5H <- readPNG(file.path("MakeFigures/Figure5Components/Density_Plot_Treatment_PK: Δssg GFP-PAO1ΔlasRΔrhlR mCherry.png"))


# Create labeled graphical objects (grobs) for each image with margins
Fig_5A <- arrangeGrob(
  grobs = list(rasterGrob(img_5A, interpolate = TRUE)),
  top = textGrob("A.", x = 0.05, y = 0.95, just = c("left", "top"), gp = gpar(fontsize = 14, fontface = "bold")),
  padding = unit(c(-0.5, -0.5, -0.5, -0.5), "lines")  # Add margins around the image
)
Fig_5B <- arrangeGrob(
  grobs = list(rasterGrob(img_5B, interpolate = TRUE)),
  top = textGrob("B.", x = 0.05, y = 0.95, just = c("left", "top"), gp = gpar(fontsize = 14, fontface = "bold")),
  padding = unit(c(-0.5, -0.5, -0.5, -0.5), "lines")
)
Fig_5C <- arrangeGrob(
  grobs = list(rasterGrob(img_5C, interpolate = TRUE)),
  top = textGrob("C.", x = 0.05, y = 0.95, just = c("left", "top"), gp = gpar(fontsize = 14, fontface = "bold")),
  padding = unit(c(-0.5, -0.5, -0.5, -0.5), "lines")
)
Fig_5D <- arrangeGrob(
  grobs = list(rasterGrob(img_5D, interpolate = TRUE)),
  top = textGrob("D.", x = 0.05, y = 0.95, just = c("left", "top"), gp = gpar(fontsize = 14, fontface = "bold")),
  padding = unit(c(-0.5, -0.5, -0.5, -0.5), "lines")
)
Fig_5E <- arrangeGrob(
  grobs = list(rasterGrob(img_5E, interpolate = TRUE)),
  top = textGrob("E.", x = 0.05, y = 0.95, just = c("left", "top"), gp = gpar(fontsize = 14, fontface = "bold")),
  padding = unit(c(-0.5, -0.5, -0.5, -0.5), "lines")
)
Fig_5F <- arrangeGrob(
  grobs = list(rasterGrob(img_5F, interpolate = TRUE)),
  top = textGrob("F.", x = 0.05, y = 0.95, just = c("left", "top"), gp = gpar(fontsize = 14, fontface = "bold")),
  padding = unit(c(-0.5, -0.5, -0.5, -0.5), "lines")
)
Fig_5G <- arrangeGrob(
  grobs = list(rasterGrob(img_5G, interpolate = TRUE)),
  top = textGrob("G.", x = 0.05, y = 0.95, just = c("left", "top"), gp = gpar(fontsize = 14, fontface = "bold")),
  padding = unit(c(-0.5, -0.5, -0.5, -0.5), "lines")
)
Fig_5H <- arrangeGrob(
  grobs = list(rasterGrob(img_5H, interpolate = TRUE)),
  top = textGrob("H.", x = 0.05, y = 0.95, just = c("left", "top"), gp = gpar(fontsize = 14, fontface = "bold")),
  padding = unit(c(-0.5, -0.5, -0.5, -0.5), "lines")
)
Fig_5I <- arrangeGrob(
  grobs = list(rasterGrob(img_5I, interpolate = TRUE)),
  top = textGrob("I.", x = 0.05, y = 0.95, just = c("left", "top"), gp = gpar(fontsize = 14, fontface = "bold")),
  padding = unit(c(-0.5, -0.5, -0.5, -0.5), "lines")
)


# Arrange the images in a 2x3 grid with reduced space between rows
Fig5 <- grid.arrange(
  Fig_5A, Fig_5B, Fig_5C, Fig_5D, 
  Fig_5E, Fig_5F, Fig_5G, Fig_5H, 
  Fig_5I,
  ncol = 4, nrow = 3,
  widths = unit(c(5, 5, 5,5), "in"),  # Adjust column widths
  heights = unit(c(5, 5,5), "in"),  # Reduce space between rows
  padding = unit(c(0, 0, 0, 0), "in")  # Reduce padding around the plot
)

#save Fig 1
ggsave("Fig5A-I.png", plot = Fig5, width = 20, height = 15, units = "in", dpi = 300, bg = "white")

