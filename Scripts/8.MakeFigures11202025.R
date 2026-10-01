#copywrite koconnor 2025
#makefigures 09/19/2025

library(png)
library(grid)
library(gridExtra)
library(tidyverse)
library(tiff)

rm(list = ls())
#Make Figure 1
# Load the images
img_1A <- readTIFF("Images/Fig1_Images/pao1_rep2_image2.tif")
img_1B <- readTIFF("Images/Fig1_Images/ssg_rep2_image2.tif")
img_1C <- readTIFF("Images/Fig1_Images/PAO1_rep3_image2.tif")
img_1D <- readTIFF("Images/Fig1_Images/ssg_rep2_image2 2.tif")
img_1E <- readTIFF("Images/Fig1_Images/5050mix_rep3_image1.tif")
img_1F <- readPNG(file.path("boxplots/asocial_controls_boxplot.png"))

# Create labeled graphical objects (grobs) for each image with margins
Fig_1A <- arrangeGrob(
  grobs = list(rasterGrob(img_1A, interpolate = TRUE)),
  top = textGrob("A.", x = 0.05, y = 0.95, just = c("left", "top"), gp = gpar(fontsize = 20, fontface = "bold")),
  padding = unit(c(-0.5, -0.5, -0.5, -0.5), "lines")  # Add margins around the image
)
Fig_1B <- arrangeGrob(
  grobs = list(rasterGrob(img_1B, interpolate = TRUE)),
  top = textGrob("B.", x = 0.05, y = 0.95, just = c("left", "top"), gp = gpar(fontsize = 20, fontface = "bold")),
  padding = unit(c(-0.5, -0.5, -0.5, -0.5), "lines")
)
Fig_1C <- arrangeGrob(
  grobs = list(rasterGrob(img_1C, interpolate = TRUE)),
  top = textGrob("C.", x = 0.05, y = 0.95, just = c("left", "top"), gp = gpar(fontsize = 20, fontface = "bold")),
  padding = unit(c(-0.5, -0.5, -0.5, -0.5), "lines")
)
Fig_1D <- arrangeGrob(
  grobs = list(rasterGrob(img_1D, interpolate = TRUE)),
  top = textGrob("D.", x = 0.05, y = 0.95, just = c("left", "top"), gp = gpar(fontsize = 20, fontface = "bold")),
  padding = unit(c(-0.5, -0.5, -0.5, -0.5), "lines")
)
Fig_1E <- arrangeGrob(
  grobs = list(rasterGrob(img_1E, interpolate = TRUE)),
  top = textGrob("E.", x = 0.05, y = 0.95, just = c("left", "top"), gp = gpar(fontsize = 20, fontface = "bold")),
  padding = unit(c(-0.5, -0.5, -0.5, -0.5), "lines")
)
Fig_1F <- arrangeGrob(
  grobs = list(rasterGrob(img_1F, interpolate = TRUE)),
  top = textGrob("F.", x = 0.05, y = 0.95, just = c("left", "top"), gp = gpar(fontsize = 20, fontface = "bold")),
  padding = unit(c(-0.5, -0.5, -0.5, -0.5), "lines")
)

# Arrange the images in a 2x3 grid with reduced space between rows
row1 <- arrangeGrob(Fig_1A, Fig_1B, ncol = 2)

# Row 2: center 3 plots with spacing on both sides
row2 <- arrangeGrob(
  Fig_1C, Fig_1D, Fig_1E,
  ncol = 3,
  widths = unit(c(1, 1, 1), "null")
)

# Row 4: center K by placing it in a 3-column layout with empty space
row3 <- arrangeGrob(
  nullGrob(), Fig_1F, nullGrob(),
  ncol = 3,
  widths = unit(c(0, 4, 0), "null")  # Makes K centered and larger
)

# Combine all rows into final figure
Fig1 <- grid.arrange(
  row1, row2, row3,
  ncol = 1,
  heights = unit(c(5, 5, 5), "in")
)

ggsave("Figures/Fig1_A-F_New.png", plot = Fig1, width = 15, height = 15, units = "in", dpi = 300, bg = "white")

rm(list = ls()) #clear environment

#make figure S1
img_S1A <- readTIFF("Images/Fig1_Images/pao1mCmono_bsa_rep1_image2.tif")
img_S1B <- readTIFF("Images/Fig1_Images/ssgmCmono_bsa_rep1_image1.tif")
img_S1C <- readPNG(file.path("densityplots/Density_Plot_Treatment_Asocial: PAO1 GFP-PAO1 mCherry.png"))
img_S1D <- readPNG(file.path("densityplots/Density_Plot_Treatment_Asocial: Δssg GFP-Δssg mCherry.png"))
img_S1E <- readPNG(file.path("densityplots/Density_Plot_Treatment_Asocial: PAO1 GFP-Δssg mCherry.png"))

Fig_S1A <- arrangeGrob(
  grobs = list(rasterGrob(img_S1A, interpolate = TRUE)),
  top = textGrob("A.", x = 0.05, y = 0.95, just = c("left", "top"), gp = gpar(fontsize = 20, fontface = "bold")),
  padding = unit(c(-0.5, -0.5, -0.5, -0.5), "lines")  # Add margins around the image
)
Fig_S1B <- arrangeGrob(
  grobs = list(rasterGrob(img_S1B, interpolate = TRUE)),
  top = textGrob("B.", x = 0.05, y = 0.95, just = c("left", "top"), gp = gpar(fontsize = 20, fontface = "bold")),
  padding = unit(c(-0.5, -0.5, -0.5, -0.5), "lines")
)
Fig_S1C <- arrangeGrob(
  grobs = list(rasterGrob(img_S1C, interpolate = TRUE)),
  top = textGrob("C.", x = 0.05, y = 0.95, just = c("left", "top"), gp = gpar(fontsize = 20, fontface = "bold")),
  padding = unit(c(-0.5, -0.5, -0.5, -0.5), "lines")
)
Fig_S1D <- arrangeGrob(
  grobs = list(rasterGrob(img_S1D, interpolate = TRUE)),
  top = textGrob("D.", x = 0.05, y = 0.95, just = c("left", "top"), gp = gpar(fontsize = 20, fontface = "bold")),
  padding = unit(c(-0.5, -0.5, -0.5, -0.5), "lines")
)
Fig_S1E <- arrangeGrob(
  grobs = list(rasterGrob(img_S1E, interpolate = TRUE)),
  top = textGrob("E.", x = 0.05, y = 0.95, just = c("left", "top"), gp = gpar(fontsize = 20, fontface = "bold")),
  padding = unit(c(-0.5, -0.5, -0.5, -0.5), "lines")
)

# Arrange the images in a 2x3 grid with reduced space between rows
row1 <- arrangeGrob(Fig_S1A, Fig_S1B, ncol = 2)

# Row 2: center 3 plots with spacing on both sides
row2 <- arrangeGrob(
  Fig_S1C, Fig_S1D, Fig_S1E,
  ncol = 3,
  widths = unit(c(1, 1, 1), "null")
)

FigS1 <- grid.arrange(
  row1, row2,
  ncol = 1,
  heights = unit(c(5, 5), "in")
)

ggsave("Figures/FigS1_New.png", plot = FigS1, width = 15, height = 10, units = "in", dpi = 300, bg = "white")

rm(list = ls()) #clear environment

#Make Figure 2
# Load the images
img_2A <- readTIFF("Images/Fig2_Images/pao1gfpmC_rep1_image1.tif")
img_2B <- readTIFF("Images/Fig2_Images/ssggfpmC_rep2_image1.tif")
img_2C <- readTIFF("Images/Fig2_Images/5050pao1gfp-ssgmC_rep1_image2.tif")
img_2D <- readPNG(file.path("boxplots/social_controls_boxplot.png"))

# Create labeled graphical objects (grobs) for each image with margins
Fig_2A <- arrangeGrob(
  grobs = list(rasterGrob(img_2A, interpolate = TRUE)),
  top = textGrob("A.", x = 0.05, y = 0.95, just = c("left", "top"), gp = gpar(fontsize = 20, fontface = "bold")),
  padding = unit(c(-0.5, -0.5, -0.5, -0.5), "lines")  # Add margins around the image
)
Fig_2B <- arrangeGrob(
  grobs = list(rasterGrob(img_2B, interpolate = TRUE)),
  top = textGrob("B.", x = 0.05, y = 0.95, just = c("left", "top"), gp = gpar(fontsize = 20, fontface = "bold")),
  padding = unit(c(-0.5, -0.5, -0.5, -0.5), "lines")
)
Fig_2C <- arrangeGrob(
  grobs = list(rasterGrob(img_2C, interpolate = TRUE)),
  top = textGrob("C.", x = 0.05, y = 0.95, just = c("left", "top"), gp = gpar(fontsize = 20, fontface = "bold")),
  padding = unit(c(-0.5, -0.5, -0.5, -0.5), "lines")
)
Fig_2D <- arrangeGrob(
  grobs = list(rasterGrob(img_2D, interpolate = TRUE)),
  top = textGrob("D.", x = 0.05, y = 0.95, just = c("left", "top"), gp = gpar(fontsize = 20, fontface = "bold")),
  padding = unit(c(-0.5, -0.5, -0.5, -0.5), "lines")
)


row1 <- arrangeGrob(Fig_2A, Fig_2B, Fig_2C, ncol = 3)

# Row 2: another centered 3
row2 <- arrangeGrob(
  Fig_2D,
  ncol = 1,
  widths = unit(3, "null")
)

Fig2 <- grid.arrange(
  row1, row2,
  ncol = 1,
  heights = unit(c(5, 5), "in")
)

#save Fig 2
ggsave("Figures/Fig2_A-G_New.png", plot = Fig2, width = 15, height = 10, units = "in", dpi = 300, bg = "white")

rm(list = ls()) #clear environment

#make Figure S2
img_S2A <- readPNG(file.path("densityplots/Density_Plot_Treatment_Social: PAO1 GFP-PAO1 mCherry.png"))
img_S2B <- readPNG(file.path("densityplots/Density_Plot_Treatment_Social: Δssg GFP-Δssg mCherry.png"))
img_S2C <- readPNG(file.path("densityplots/Density_Plot_Treatment_Social: PAO1 GFP-Δssg mCherry.png"))

Fig_S2A <- arrangeGrob(
  grobs = list(rasterGrob(img_S2A, interpolate = TRUE)),
  top = textGrob("A.", x = 0.05, y = 0.95, just = c("left", "top"), gp = gpar(fontsize = 20, fontface = "bold")),
  padding = unit(c(-0.5, -0.5, -0.5, -0.5), "lines")  # Add margins around the image
)
Fig_S2B <- arrangeGrob(
  grobs = list(rasterGrob(img_S2B, interpolate = TRUE)),
  top = textGrob("B.", x = 0.05, y = 0.95, just = c("left", "top"), gp = gpar(fontsize = 20, fontface = "bold")),
  padding = unit(c(-0.5, -0.5, -0.5, -0.5), "lines")
)
Fig_S2C <- arrangeGrob(
  grobs = list(rasterGrob(img_S2C, interpolate = TRUE)),
  top = textGrob("C.", x = 0.05, y = 0.95, just = c("left", "top"), gp = gpar(fontsize = 20, fontface = "bold")),
  padding = unit(c(-0.5, -0.5, -0.5, -0.5), "lines")
)

row1 <- arrangeGrob(Fig_S2A, Fig_S2B, Fig_S2C, ncol = 3)

FigS2 <- grid.arrange(
  row1,
  ncol = 1,
  heights = unit(c(5), "in")
)

ggsave("Figures/FigS2_A-C_New.png", plot = FigS2, width = 15, height = 5, units = "in", dpi = 300, bg = "white")


rm(list = ls()) #clear environment
#Make Figure 3
# Load the images
img_3A <- readTIFF("Images/Fig3_Images/pao150-50lasRrhlR_rep3_image1.tif")
img_3B <- readTIFF("Images/Fig3_Images/ssg50-50lasRrhlRssg_rep2_image1.tif")
img_3C <- readTIFF("Images/Fig3_Images/pao150-50lasRrhlRssg_rep3_image1.tif")
img_3D <- readTIFF("Images/Fig3_Images/ssg50-50lasRrhlR_rep2_image1.tif")
img_3E <- readPNG(file.path("boxplots/asocial_cheats_boxplot.png"))


# Create labeled graphical objects (grobs) for each image with margins
Fig_3A <- arrangeGrob(
  grobs = list(rasterGrob(img_3A, interpolate = TRUE)),
  top = textGrob("A.", x = 0.05, y = 0.95, just = c("left", "top"), gp = gpar(fontsize = 20, fontface = "bold")),
  padding = unit(c(-0.5, -0.5, -0.5, -0.5), "lines")  # Add margins around the image
)
Fig_3B <- arrangeGrob(
  grobs = list(rasterGrob(img_3B, interpolate = TRUE)),
  top = textGrob("B.", x = 0.05, y = 0.95, just = c("left", "top"), gp = gpar(fontsize = 20, fontface = "bold")),
  padding = unit(c(-0.5, -0.5, -0.5, -0.5), "lines")
)
Fig_3C <- arrangeGrob(
  grobs = list(rasterGrob(img_3C, interpolate = TRUE)),
  top = textGrob("C.", x = 0.05, y = 0.95, just = c("left", "top"), gp = gpar(fontsize = 20, fontface = "bold")),
  padding = unit(c(-0.5, -0.5, -0.5, -0.5), "lines")
)
Fig_3D <- arrangeGrob(
  grobs = list(rasterGrob(img_3D, interpolate = TRUE)),
  top = textGrob("D.", x = 0.05, y = 0.95, just = c("left", "top"), gp = gpar(fontsize = 20, fontface = "bold")),
  padding = unit(c(-0.5, -0.5, -0.5, -0.5), "lines")
)
Fig_3E <- arrangeGrob(
  grobs = list(rasterGrob(img_3E, interpolate = TRUE)),
  top = textGrob("E.", x = 0.05, y = 0.95, just = c("left", "top"), gp = gpar(fontsize = 20, fontface = "bold")),
  padding = unit(c(-0.5, -0.5, -0.5, -0.5), "lines")
)


# Arrange the images in a 2x3 grid with reduced space between rows
row1 <- arrangeGrob(Fig_3A, Fig_3B, Fig_3C, Fig_3D, ncol = 4)

# Row 3: another centered 3
row2 <- arrangeGrob(
  Fig_3E,
  ncol = 1,
  widths = unit(4, "null")
)

Fig3 <- grid.arrange(
  row1, row2,
  ncol = 1,
  heights = unit(c(5, 5), "in")
)
#save Fig 1
ggsave("Figures/Fig3A-E_New.png", plot = Fig3, width = 20, height = 10, units = "in", dpi = 300, bg = "white")


rm(list = ls()) #clear environment

#make figure S3
#include OS grown monoculture lasRrhlR and lasRrhlRssg
#img_S3A <- readPNG(file.path(""))
#img_S3B <- readPNG(file.path(""))
img_S3C <- readPNG(file.path("densityplots/Density_Plot_Treatment_Asocial: PAO1 GFP-PAO1ΔlasRΔrhlR mCherry.png"))
img_S3D <- readPNG(file.path("densityplots/Density_Plot_Treatment_Asocial: Δssg GFP-ΔssgΔlasRΔrhlR mCherry.png"))
img_S3E <- readPNG(file.path("densityplots/Density_Plot_Treatment_Asocial: PAO1 GFP-ΔssgΔlasRΔrhlR mCherry.png"))
img_S3F <- readPNG(file.path("densityplots/Density_Plot_Treatment_Asocial: Δssg GFP-ΔssgΔlasRΔrhlR mCherry.png"))

# Create labeled graphical objects (grobs) for each image with margins
#Fig_S3A <- arrangeGrob(
#  grobs = list(rasterGrob(img_S3A, interpolate = TRUE)),
#  top = textGrob("A.", x = 0.05, y = 0.95, just = c("left", "top"), gp = gpar(fontsize = 20, fontface = "bold")),
#  padding = unit(c(-0.5, -0.5, -0.5, -0.5), "lines")  # Add margins around the image
#)
#Fig_S3B <- arrangeGrob(
#  grobs = list(rasterGrob(img_S3B, interpolate = TRUE)),
#  top = textGrob("B.", x = 0.05, y = 0.95, just = c("left", "top"), gp = gpar(fontsize = 20, fontface = "bold")),
#  padding = unit(c(-0.5, -0.5, -0.5, -0.5), "lines")
#)
Fig_S3C <- arrangeGrob(
  grobs = list(rasterGrob(img_S3C, interpolate = TRUE)),
  top = textGrob("C.", x = 0.05, y = 0.95, just = c("left", "top"), gp = gpar(fontsize = 20, fontface = "bold")),
  padding = unit(c(-0.5, -0.5, -0.5, -0.5), "lines")
)
Fig_S3D <- arrangeGrob(
  grobs = list(rasterGrob(img_S3D, interpolate = TRUE)),
  top = textGrob("D.", x = 0.05, y = 0.95, just = c("left", "top"), gp = gpar(fontsize = 20, fontface = "bold")),
  padding = unit(c(-0.5, -0.5, -0.5, -0.5), "lines")
)
Fig_S3E <- arrangeGrob(
  grobs = list(rasterGrob(img_S3E, interpolate = TRUE)),
  top = textGrob("E.", x = 0.05, y = 0.95, just = c("left", "top"), gp = gpar(fontsize = 20, fontface = "bold")),
  padding = unit(c(-0.5, -0.5, -0.5, -0.5), "lines")
)
Fig_S3F <- arrangeGrob(
  grobs = list(rasterGrob(img_S3F, interpolate = TRUE)),
  top = textGrob("F.", x = 0.05, y = 0.95, just = c("left", "top"), gp = gpar(fontsize = 20, fontface = "bold")),
  padding = unit(c(-0.5, -0.5, -0.5, -0.5), "lines")
)

#row1 <- arrangeGrob(Fig_S3A, Fig_S3B, ncol = 2)

row2 <- arrangeGrob(Fig_S3C, Fig_S3D, Fig_S3E, Fig_S3F, ncol = 4)


FigS3 <- grid.arrange(
  #row1, row2,
  row2,
  ncol = 1,
  heights = unit(c(5), "in")
)

#save Fig 1
ggsave("Figures/SuppFigS3A-F_New.png", plot = FigS3, width = 20, height = 5, units = "in", dpi = 300, bg = "white")


rm(list = ls()) #clear environment

#Make Figure 4
# Load the images
img_4A <- readTIFF("Images/Fig4_Images/pao1_rep1_image2.tif")
img_4B <- readTIFF("Images/Fig4_Images/ssg_rep3_image2.tif")
img_4C <- readTIFF("Images/Fig4_Images/lasRrhlRmC_rep1_image2.tif")
img_4D <- readTIFF("Images/Fig4_Images/lasRrhlRssgmC_rep1_image2.tif")

img_4E <- readTIFF("Images/Fig4_Images/pao1gfp50-50lasRrhlRmC-bsa1caa0.05_rep1_image2.tif")
img_4F <- readTIFF("Images/Fig4_Images/ssggfp50-50lasRrhlRssgmC-bsa1caa0.05_rep1_image2.tif")
img_4G <- readTIFF("Images/Fig4_Images/pao1gfp50-50lasRrhlRssg-bsa1caa0.05_rep2_image2.tif")
img_4H <- readTIFF("Images/Fig4_Images/ssggfp50-50lasRrhlRmC-bsa1caa0.05_rep3_image1.tif")

img_4I <- readPNG(file.path("boxplots/social_cheats_boxplot.png"))



# Create labeled graphical objects (grobs) for each image with margins
Fig_4A <- arrangeGrob(
  grobs = list(rasterGrob(img_4A, interpolate = TRUE)),
  top = textGrob("A.", x = 0.05, y = 0.95, just = c("left", "top"), gp = gpar(fontsize = 20, fontface = "bold")),
  padding = unit(c(-0.5, -0.5, -0.5, -0.5), "lines")  # Add margins around the image
)
Fig_4B <- arrangeGrob(
  grobs = list(rasterGrob(img_4B, interpolate = TRUE)),
  top = textGrob("B.", x = 0.05, y = 0.95, just = c("left", "top"), gp = gpar(fontsize = 20, fontface = "bold")),
  padding = unit(c(-0.5, -0.5, -0.5, -0.5), "lines")
)
Fig_4C <- arrangeGrob(
  grobs = list(rasterGrob(img_4C, interpolate = TRUE)),
  top = textGrob("C.", x = 0.05, y = 0.95, just = c("left", "top"), gp = gpar(fontsize = 20, fontface = "bold")),
  padding = unit(c(-0.5, -0.5, -0.5, -0.5), "lines")
)
Fig_4D <- arrangeGrob(
  grobs = list(rasterGrob(img_4D, interpolate = TRUE)),
  top = textGrob("D.", x = 0.05, y = 0.95, just = c("left", "top"), gp = gpar(fontsize = 20, fontface = "bold")),
  padding = unit(c(-0.5, -0.5, -0.5, -0.5), "lines")
)
Fig_4E <- arrangeGrob(
  grobs = list(rasterGrob(img_4E, interpolate = TRUE)),
  top = textGrob("E.", x = 0.05, y = 0.95, just = c("left", "top"), gp = gpar(fontsize = 20, fontface = "bold")),
  padding = unit(c(-0.5, -0.5, -0.5, -0.5), "lines")
)
Fig_4F <- arrangeGrob(
  grobs = list(rasterGrob(img_4F, interpolate = TRUE)),
  top = textGrob("F.", x = 0.05, y = 0.95, just = c("left", "top"), gp = gpar(fontsize = 20, fontface = "bold")),
  padding = unit(c(-0.5, -0.5, -0.5, -0.5), "lines")
)
Fig_4G <- arrangeGrob(
  grobs = list(rasterGrob(img_4G, interpolate = TRUE)),
  top = textGrob("G.", x = 0.05, y = 0.95, just = c("left", "top"), gp = gpar(fontsize = 20, fontface = "bold")),
  padding = unit(c(-0.5, -0.5, -0.5, -0.5), "lines")
)
Fig_4H <- arrangeGrob(
  grobs = list(rasterGrob(img_4H, interpolate = TRUE)),
  top = textGrob("H.", x = 0.05, y = 0.95, just = c("left", "top"), gp = gpar(fontsize = 20, fontface = "bold")),
  padding = unit(c(-0.5, -0.5, -0.5, -0.5), "lines")
)
Fig_4I <- arrangeGrob(
  grobs = list(rasterGrob(img_4I, interpolate = TRUE)),
  top = textGrob("I.", x = 0.05, y = 0.95, just = c("left", "top"), gp = gpar(fontsize = 20, fontface = "bold")),
  padding = unit(c(-0.5, -0.5, -0.5, -0.5), "lines")
)



row1 <- arrangeGrob(Fig_4A, Fig_4B, Fig_4C, Fig_4D, ncol = 4)

row2 <- arrangeGrob(Fig_4E, Fig_4F, Fig_4G, Fig_4H, ncol = 4)

# Row 2: center 3 plots with spacing on both sides
row3 <- arrangeGrob(
  Fig_4I,
  ncol = 1,
  widths = unit(c(4), "null")
)

# Combine all rows into final figure
Fig4 <- grid.arrange(
  row1, row2, row3,
  ncol = 1,
  heights = unit(c(5, 5, 5), "in")
)


#save Fig 1
ggsave("Figures/New_Fig4_A-J.png", plot = Fig4, width = 20, height = 15, units = "in", dpi = 300, bg = "white")


rm(list = ls()) #clear environment

#supp Figure s4

img_S4A <- readPNG(file.path("od_data/PK_titration.png"))

img_S4B <- readPNG(file.path("densityplots/Density_Plot_Treatment_Social: PAO1 GFP-PAO1ΔlasRΔrhlR mCherry.png"))
img_S4C <- readPNG(file.path("densityplots/Density_Plot_Treatment_Social: Δssg GFP-ΔssgΔlasRΔrhlR mCherry.png"))
img_S4D <- readPNG(file.path("densityplots/Density_Plot_Treatment_Social: PAO1 GFP-ΔssgΔlasRΔrhlR mCherry.png"))
img_S4E <- readPNG(file.path("densityplots/Density_Plot_Treatment_Social: Δssg GFP-PAO1ΔlasRΔrhlR mCherry.png"))

img_S4F <- readTIFF("Images/Fig4_Images/pao1gfp50-50lasRrhlRmC-pk0.5_rep3_image1.tif")
img_S4G <- readTIFF("Images/Fig4_Images/ssggfp50-50lasRrhlRssgmC-pk0.5_rep2_image1.tif")
img_S4H <- readTIFF("Images/Fig4_Images/pao1gfp50-50lasRrhlRssg-pk0.,5_rep2_image1.tif")
img_S4I <- readTIFF("Images/Fig4_Images/ssggfp50-50lasRrhlRmC-pk0.5_rep2_image1.tif")

img_S4J <- readPNG(file.path("densityplots/Density_Plot_Treatment_PK: PAO1 GFP-PAO1ΔlasRΔrhlR mCherry.png"))
img_S4K <- readPNG(file.path("densityplots/Density_Plot_Treatment_PK: Δssg GFP-ΔssgΔlasRΔrhlR mCherry.png"))
img_S4L <- readPNG(file.path("densityplots/Density_Plot_Treatment_PK: PAO1 GFP-ΔssgΔlasRΔrhlR mCherry.png"))
img_S4M <- readPNG(file.path("densityplots/Density_Plot_Treatment_PK: Δssg GFP-PAO1ΔlasRΔrhlR mCherry.png"))

img_S4N <- readPNG(file.path("boxplots/pk_cheats_boxplot.png"))

# Create labeled graphical objects (grobs) for each image with margins
Fig_S4A <- arrangeGrob(
  grobs = list(rasterGrob(img_S4A, interpolate = TRUE)),
  top = textGrob("A.", x = 0.05, y = 0.95, just = c("left", "top"), gp = gpar(fontsize = 20, fontface = "bold")),
  padding = unit(c(-0.5, -0.5, -0.5, -0.5), "lines")  # Add margins around the image
)
Fig_S4B <- arrangeGrob(
  grobs = list(rasterGrob(img_S4B, interpolate = TRUE)),
  top = textGrob("B.", x = 0.05, y = 0.95, just = c("left", "top"), gp = gpar(fontsize = 20, fontface = "bold")),
  padding = unit(c(-0.5, -0.5, -0.5, -0.5), "lines")
)
Fig_S4C <- arrangeGrob(
  grobs = list(rasterGrob(img_S4C, interpolate = TRUE)),
  top = textGrob("C.", x = 0.05, y = 0.95, just = c("left", "top"), gp = gpar(fontsize = 20, fontface = "bold")),
  padding = unit(c(-0.5, -0.5, -0.5, -0.5), "lines")
)
Fig_S4D <- arrangeGrob(
  grobs = list(rasterGrob(img_S4D, interpolate = TRUE)),
  top = textGrob("D.", x = 0.05, y = 0.95, just = c("left", "top"), gp = gpar(fontsize = 20, fontface = "bold")),
  padding = unit(c(-0.5, -0.5, -0.5, -0.5), "lines")
)
Fig_S4E <- arrangeGrob(
  grobs = list(rasterGrob(img_S4E, interpolate = TRUE)),
  top = textGrob("E.", x = 0.05, y = 0.95, just = c("left", "top"), gp = gpar(fontsize = 20, fontface = "bold")),
  padding = unit(c(-0.5, -0.5, -0.5, -0.5), "lines")
)
Fig_S4F <- arrangeGrob(
  grobs = list(rasterGrob(img_S4F, interpolate = TRUE)),
  top = textGrob("F.", x = 0.05, y = 0.95, just = c("left", "top"), gp = gpar(fontsize = 20, fontface = "bold")),
  padding = unit(c(-0.5, -0.5, -0.5, -0.5), "lines")
)
Fig_S4G <- arrangeGrob(
  grobs = list(rasterGrob(img_S4G, interpolate = TRUE)),
  top = textGrob("G.", x = 0.05, y = 0.95, just = c("left", "top"), gp = gpar(fontsize = 20, fontface = "bold")),
  padding = unit(c(-0.5, -0.5, -0.5, -0.5), "lines")
)
Fig_S4H <- arrangeGrob(
  grobs = list(rasterGrob(img_S4H, interpolate = TRUE)),
  top = textGrob("H.", x = 0.05, y = 0.95, just = c("left", "top"), gp = gpar(fontsize = 20, fontface = "bold")),
  padding = unit(c(-0.5, -0.5, -0.5, -0.5), "lines")
)
Fig_S4I <- arrangeGrob(
  grobs = list(rasterGrob(img_S4I, interpolate = TRUE)),
  top = textGrob("I.", x = 0.05, y = 0.95, just = c("left", "top"), gp = gpar(fontsize = 20, fontface = "bold")),
  padding = unit(c(-0.5, -0.5, -0.5, -0.5), "lines")
)
Fig_S4J <- arrangeGrob(
  grobs = list(rasterGrob(img_S4J, interpolate = TRUE)),
  top = textGrob("J.", x = 0.05, y = 0.95, just = c("left", "top"), gp = gpar(fontsize = 20, fontface = "bold")),
  padding = unit(c(-0.5, -0.5, -0.5, -0.5), "lines")
)
Fig_S4K <- arrangeGrob(
  grobs = list(rasterGrob(img_S4K, interpolate = TRUE)),
  top = textGrob("K.", x = 0.05, y = 0.95, just = c("left", "top"), gp = gpar(fontsize = 20, fontface = "bold")),
  padding = unit(c(-0.5, -0.5, -0.5, -0.5), "lines")
)
Fig_S4L <- arrangeGrob(
  grobs = list(rasterGrob(img_S4L, interpolate = TRUE)),
  top = textGrob("L.", x = 0.05, y = 0.95, just = c("left", "top"), gp = gpar(fontsize = 20, fontface = "bold")),
  padding = unit(c(-0.5, -0.5, -0.5, -0.5), "lines")
)
Fig_S4M <- arrangeGrob(
  grobs = list(rasterGrob(img_S4M, interpolate = TRUE)),
  top = textGrob("M.", x = 0.05, y = 0.95, just = c("left", "top"), gp = gpar(fontsize = 20, fontface = "bold")),
  padding = unit(c(-0.5, -0.5, -0.5, -0.5), "lines")
)
Fig_S4N <- arrangeGrob(
  grobs = list(rasterGrob(img_S4N, interpolate = TRUE)),
  top = textGrob("N.", x = 0.05, y = 0.95, just = c("left", "top"), gp = gpar(fontsize = 20, fontface = "bold")),
  padding = unit(c(-0.5, -0.5, -0.5, -0.5), "lines")
)

# Row 1
row1 <- arrangeGrob(
  Fig_S4A,
  ncol = 1,
  widths = unit(c(4), "null")
)

row2 <- arrangeGrob(Fig_S4B, Fig_S4C, Fig_S4D, Fig_S4E, ncol = 4)

row3 <- arrangeGrob(Fig_S4F, Fig_S4G, Fig_S4H, Fig_S4I, ncol = 4)

row4 <- arrangeGrob(Fig_S4J, Fig_S4K, Fig_S4L, Fig_S4M, ncol = 4)

row4 <- arrangeGrob(
  Fig_S4N,
  ncol = 1,
  widths = unit(c(4), "null")
)


# Combine all rows into final figure
FigS4 <- grid.arrange(
  row1, row2, row3, row4,
  ncol = 1,
  heights = unit(c(5, 5, 5, 5), "in")
)

ggsave("Figures/NewSuppFigS4_A-J.png", plot = FigS4, width = 20, height = 20, units = "in", dpi = 300, bg = "white")



rm(list = ls()) #clear environment

#Make Figure 5
# Load the images
img_5A <- readTIFF("Images/Fig5_Images/pao1gfp100-1lasRrhlRmC-bsa1caa0.05_rep2_image2.tif")
img_5B <- readTIFF("Images/Fig5_Images/pao1gfp10-1lasRrhlRmC-bsa1caa0.05_rep2_image1.tif")
img_5C <- readTIFF("Images/Fig5_Images/pao1gfp50-50lasRrhlRmC-bsa1caa0.05_rep3_image1.tif")

img_5D <- readTIFF("Images/Fig5_Images/ssggfp100-1lasRrhlRssgmC-bsa1caa0.05_rep2_image2.tif")
img_5E <- readTIFF("Images/Fig5_Images/ssggfp10-1lasRrhlRssgmC-bsa1caa0.05_rep1_image1.tif")
img_5F <- readTIFF("Images/Fig5_Images/ssggfp50-50lasRrhlRssgmC-bsa1caa0.05_rep3_image1.tif")

img_5G <- readTIFF("Images/Fig5_Images/pao1gfp100-1lasRrhlRssg-bsa1caa0.05_rep2_image2.tif")
img_5H <- readTIFF("Images/Fig5_Images/pao1gfp10-1lasRrhlRssg-bsa1caa0.05_rep3_image1.tif")
img_5I <- readTIFF("Images/Fig5_Images/pao1gfp50-50lasRrhlRssg-bsa1caa0.05_rep2_image2.tif")

img_5J <- readTIFF("Images/Fig5_Images/ssggfp100-1lasRrhlRmC-bsa1caa0.05_rep3_image1.tif")
img_5K <- readTIFF("Images/Fig5_Images/ssggfp10-1lasRrhlRmC-bsa1caa0.05_rep2_image2.tif")
img_5L <- readTIFF("Images/Fig5_Images/ssggfp50-50lasRrhlRmC-bsa1caa0.05_rep3_image1.tif")

img_5M <- readPNG(file.path("cheaterfitness/cheaterfitnesvsstarting.png"))


# Create labeled graphical objects (grobs) for each image with margins
Fig_5A <- arrangeGrob(
  grobs = list(rasterGrob(img_5A, interpolate = TRUE)),
  top = textGrob("A.", x = 0.05, y = 0.95, just = c("left", "top"), gp = gpar(fontsize = 20, fontface = "bold")),
  padding = unit(c(-0.5, -0.5, -0.5, -0.5), "lines")  # Add margins around the image
)
Fig_5B <- arrangeGrob(
  grobs = list(rasterGrob(img_5B, interpolate = TRUE)),
  top = textGrob("B.", x = 0.05, y = 0.95, just = c("left", "top"), gp = gpar(fontsize = 20, fontface = "bold")),
  padding = unit(c(-0.5, -0.5, -0.5, -0.5), "lines")
)
Fig_5C <- arrangeGrob(
  grobs = list(rasterGrob(img_5C, interpolate = TRUE)),
  top = textGrob("C.", x = 0.05, y = 0.95, just = c("left", "top"), gp = gpar(fontsize = 20, fontface = "bold")),
  padding = unit(c(-0.5, -0.5, -0.5, -0.5), "lines")
)
Fig_5D <- arrangeGrob(
  grobs = list(rasterGrob(img_5D, interpolate = TRUE)),
  top = textGrob("D.", x = 0.05, y = 0.95, just = c("left", "top"), gp = gpar(fontsize = 20, fontface = "bold")),
  padding = unit(c(-0.5, -0.5, -0.5, -0.5), "lines")
)
Fig_5E <- arrangeGrob(
  grobs = list(rasterGrob(img_5E, interpolate = TRUE)),
  top = textGrob("E.", x = 0.05, y = 0.95, just = c("left", "top"), gp = gpar(fontsize = 20, fontface = "bold")),
  padding = unit(c(-0.5, -0.5, -0.5, -0.5), "lines")
)
Fig_5F <- arrangeGrob(
  grobs = list(rasterGrob(img_5F, interpolate = TRUE)),
  top = textGrob("F.", x = 0.05, y = 0.95, just = c("left", "top"), gp = gpar(fontsize = 20, fontface = "bold")),
  padding = unit(c(-0.5, -0.5, -0.5, -0.5), "lines")
)
Fig_5G <- arrangeGrob(
  grobs = list(rasterGrob(img_5G, interpolate = TRUE)),
  top = textGrob("G.", x = 0.05, y = 0.95, just = c("left", "top"), gp = gpar(fontsize = 20, fontface = "bold")),
  padding = unit(c(-0.5, -0.5, -0.5, -0.5), "lines")
)
Fig_5H <- arrangeGrob(
  grobs = list(rasterGrob(img_5H, interpolate = TRUE)),
  top = textGrob("H.", x = 0.05, y = 0.95, just = c("left", "top"), gp = gpar(fontsize = 20, fontface = "bold")),
  padding = unit(c(-0.5, -0.5, -0.5, -0.5), "lines")
)
Fig_5I <- arrangeGrob(
  grobs = list(rasterGrob(img_5I, interpolate = TRUE)),
  top = textGrob("I.", x = 0.05, y = 0.95, just = c("left", "top"), gp = gpar(fontsize = 20, fontface = "bold")),
  padding = unit(c(-0.5, -0.5, -0.5, -0.5), "lines")
)
Fig_5J <- arrangeGrob(
  grobs = list(rasterGrob(img_5J, interpolate = TRUE)),
  top = textGrob("J.", x = 0.05, y = 0.95, just = c("left", "top"), gp = gpar(fontsize = 20, fontface = "bold")),
  padding = unit(c(-0.5, -0.5, -0.5, -0.5), "lines")
)
Fig_5K <- arrangeGrob(
  grobs = list(rasterGrob(img_5K, interpolate = TRUE)),
  top = textGrob("K.", x = 0.05, y = 0.95, just = c("left", "top"), gp = gpar(fontsize = 20, fontface = "bold")),
  padding = unit(c(-0.5, -0.5, -0.5, -0.5), "lines")
)
Fig_5L <- arrangeGrob(
  grobs = list(rasterGrob(img_5L, interpolate = TRUE)),
  top = textGrob("L.", x = 0.05, y = 0.95, just = c("left", "top"), gp = gpar(fontsize = 20, fontface = "bold")),
  padding = unit(c(-0.5, -0.5, -0.5, -0.5), "lines")
)
Fig_5M <- arrangeGrob(
  grobs = list(rasterGrob(img_5M, interpolate = TRUE)),
  top = textGrob("M.", x = 0.05, y = 0.95, just = c("left", "top"), gp = gpar(fontsize = 20, fontface = "bold")),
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
ggsave("Figures/Fig5_A-M.png", plot = Fig5, width = 15, height = 30, units = "in", dpi = 300, bg = "white")

rm(list = ls()) #clear environment

#make figure 6
img_6A <- readTIFF(file.path("Images/Fig6_Images/ssgvspao1_invasion_1qsm2/RGB/pao1mC100-1ssggfp-qsm2_rep1_image1.tif"))
img_6B <- readTIFF(file.path("Images/Fig6_Images/ssgvspao1_invasion_1qsm2/RGB/pao1mC10-1ssggfp-qsm2_rep1_image1.tif"))
img_6C <- readTIFF(file.path("Images/Fig6_Images/ssgvspao1_invasion_1qsm2/RGB/pao1mC50-50ssggfp-qsm2_rep2_image2.tif"))

img_6D <- readTIFF(file.path("Images/Fig6_Images/ssgvspao1_invasion_1qsm2/RGB/pao1mC1-100ssggfp-qsm2_rep2_image1.tif"))
img_6E <- readTIFF(file.path("Images/Fig6_Images/ssgvspao1_invasion_1qsm2/RGB/pao1mC1-10ssggfp-qsm2_rep1_image2.tif"))
img_6F <- readTIFF(file.path("Images/Fig6_Images/ssgvspao1_invasion_1qsm2/RGB/pao1mC50-50ssggfp-qsm2_rep2_image1.tif"))

img_6G <- readPNG(file.path("cheaterfitness/invasionfitness.png"))


# Create labeled graphical objects (grobs) for each image with margins
Fig_6A <- arrangeGrob(
  grobs = list(rasterGrob(img_6A, interpolate = TRUE)),
  top = textGrob("A.", x = 0.05, y = 0.95, just = c("left", "top"), gp = gpar(fontsize = 20, fontface = "bold")),
  padding = unit(c(-0.5, -0.5, -0.5, -0.5), "lines")  # Add margins around the image
)
Fig_6B <- arrangeGrob(
  grobs = list(rasterGrob(img_6B, interpolate = TRUE)),
  top = textGrob("B.", x = 0.05, y = 0.95, just = c("left", "top"), gp = gpar(fontsize = 20, fontface = "bold")),
  padding = unit(c(-0.5, -0.5, -0.5, -0.5), "lines")
)
Fig_6C <- arrangeGrob(
  grobs = list(rasterGrob(img_6C, interpolate = TRUE)),
  top = textGrob("C.", x = 0.05, y = 0.95, just = c("left", "top"), gp = gpar(fontsize = 20, fontface = "bold")),
  padding = unit(c(-0.5, -0.5, -0.5, -0.5), "lines")
)
Fig_6D <- arrangeGrob(
  grobs = list(rasterGrob(img_6D, interpolate = TRUE)),
  top = textGrob("D.", x = 0.05, y = 0.95, just = c("left", "top"), gp = gpar(fontsize = 20, fontface = "bold")),
  padding = unit(c(-0.5, -0.5, -0.5, -0.5), "lines")
)
Fig_6E <- arrangeGrob(
  grobs = list(rasterGrob(img_6E, interpolate = TRUE)),
  top = textGrob("E.", x = 0.05, y = 0.95, just = c("left", "top"), gp = gpar(fontsize = 20, fontface = "bold")),
  padding = unit(c(-0.5, -0.5, -0.5, -0.5), "lines")
)
Fig_6F <- arrangeGrob(
  grobs = list(rasterGrob(img_6F, interpolate = TRUE)),
  top = textGrob("F.", x = 0.05, y = 0.95, just = c("left", "top"), gp = gpar(fontsize = 20, fontface = "bold")),
  padding = unit(c(-0.5, -0.5, -0.5, -0.5), "lines")
)
Fig_6G <- arrangeGrob(
  grobs = list(rasterGrob(img_6G, interpolate = TRUE)),
  top = textGrob("G.", x = 0.05, y = 0.95, just = c("left", "top"), gp = gpar(fontsize = 20, fontface = "bold")),
  padding = unit(c(-0.5, -0.5, -0.5, -0.5), "lines")
)



row1 <- arrangeGrob(Fig_6A, Fig_6B, Fig_6C, ncol = 3)
row2 <- arrangeGrob(Fig_6D, Fig_6E, Fig_6F, ncol = 3)

# Row 2: center 3 plots with spacing on both sides
row3 <- arrangeGrob(
  Fig_6G,
  ncol = 1,
  widths = unit(c(4), "null")
)     

# Combine all rows into final figure
Fig6 <- grid.arrange(
  row1, row2, row3,
  ncol = 1,
  heights = unit(c(5, 5, 5), "in")
)

ggsave("Figures/NewFig6_A-J.png", plot = Fig6, width = 15, height = 15, units = "in", dpi = 300, bg = "white")

#supp figure 6

rm(list = ls()) #clear environment

img_S6A <- readTIFF(file.path("Images/Fig6_Images/pao1invasionwbpL07122023/RGB/wbpLgfp100-1pao1mC_rep2_image2.tif"))
img_S6B <- readTIFF(file.path("Images/Fig6_Images/pao1invasionwbpL07122023/RGB/wbpLgfp10-1pao1mC_rep2_image2.tif"))
img_S6C <- readTIFF(file.path("Images/Fig6_Images/pao1invasionwbpL07122023/RGB/wbpLgfp50-50pao1mC_rep2_image2.tif"))

Fig_S6A <- arrangeGrob(
  grobs = list(rasterGrob(img_S6A, interpolate = TRUE)),
  top = textGrob("A.", x = 0.05, y = 0.95, just = c("left", "top"), gp = gpar(fontsize = 20, fontface = "bold")),
  padding = unit(c(-0.5, -0.5, -0.5, -0.5), "lines")  # Add margins around the image
)
Fig_S6B <- arrangeGrob(
  grobs = list(rasterGrob(img_S6B, interpolate = TRUE)),
  top = textGrob("B.", x = 0.05, y = 0.95, just = c("left", "top"), gp = gpar(fontsize = 20, fontface = "bold")),
  padding = unit(c(-0.5, -0.5, -0.5, -0.5), "lines")
)
Fig_S6C <- arrangeGrob(
  grobs = list(rasterGrob(img_S6C, interpolate = TRUE)),
  top = textGrob("C.", x = 0.05, y = 0.95, just = c("left", "top"), gp = gpar(fontsize = 20, fontface = "bold")),
  padding = unit(c(-0.5, -0.5, -0.5, -0.5), "lines")
)

row1 <- arrangeGrob(Fig_S6A, Fig_S6B, Fig_S6C, ncol = 3)

FigS6 <- grid.arrange(
  row1,
  ncol = 1,
  heights = unit(c(5), "in")
)

ggsave("Figures/NewFigS6_A-C.png", plot = FigS6, width = 15, height = 5, units = "in", dpi = 300, bg = "white")


