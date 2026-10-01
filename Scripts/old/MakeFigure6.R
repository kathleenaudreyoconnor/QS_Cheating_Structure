#make figure 6

library(png)
library(grid)
library(gridExtra)
library(tidyverse)
library(tiff)

#make figure 4

#Make Figure 4
# Load the images
img_4A <- readTIFF("MakeFigures/Figure4Components/pao1_rep1_image2.tif")
img_4B <- readTIFF("MakeFigures/Figure4Components/ssg_rep3_image2.tif")
img_4C <- readTIFF("MakeFigures/Figure4Components/lasRrhlRmC_rep1_image2.tif")
img_4D <- readTIFF("MakeFigures/Figure4Components/lasRrhlRssgmC_rep1_image2.tif")
img_4E <- readPNG(file.path("FiguresandstuffJuly2025/PK_titration.png"))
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



#save Fig 4
ggsave("FiguresandstuffJuly2025/Fig4A-N.png", plot = Fig4, width = 20, height = 30, units = "in", dpi = 300, bg = "white")

#make figure 6


img_6A <- readTIFF(file.path("TransfertoMayo/ssgvspao1_invasion_1qsm2/RGB/pao1mC100-1ssggfp-qsm2_rep1_image1.tif"))
img_6B <- readTIFF(file.path("TransfertoMayo/ssgvspao1_invasion_1qsm2/RGB/pao1mC10-1ssggfp-qsm2_rep1_image1.tif"))
img_6C <- readTIFF(file.path("TransfertoMayo/ssgvspao1_invasion_1qsm2/RGB/pao1mC50-50ssggfp-qsm2_rep2_image2.tif"))

img_6D <- readTIFF(file.path("TransfertoMayo/ssgvspao1_invasion_1qsm2/RGB/pao1mC1-100ssggfp-qsm2_rep1_image1.tif"))
img_6E <- readTIFF(file.path("TransfertoMayo/ssgvspao1_invasion_1qsm2/RGB/pao1mC1-10ssggfp-qsm2_rep1_image2.tif"))
img_6F <- readTIFF(file.path("TransfertoMayo/ssgvspao1_invasion_1qsm2/RGB/pao1mC50-50ssggfp-qsm2_rep2_image1.tif"))

img_6G <- readTIFF(file.path("TransfertoMayo/pao1invasionwbpL07122023/RGB/wbpLgfp100-1pao1mC_rep1_image1.tif"))
img_6H <- readTIFF(file.path("TransfertoMayo/pao1invasionwbpL07122023/RGB/wbpLgfp10-1pao1mC_rep2_image2.tif"))
img_6I <- readTIFF(file.path("TransfertoMayo/pao1invasionwbpL07122023/RGB/wbpLgfp50-50pao1mC_rep2_image2.tif"))

img_6J <- readPNG(file.path("FiguresandstuffJuly2025/Fig6J.png"))
  

# Create labeled graphical objects (grobs) for each image with margins
Fig_6A <- arrangeGrob(
  grobs = list(rasterGrob(img_6A, interpolate = TRUE)),
  top = textGrob("A.", x = 0.05, y = 0.95, just = c("left", "top"), gp = gpar(fontsize = 14, fontface = "bold")),
  padding = unit(c(-0.5, -0.5, -0.5, -0.5), "lines")  # Add margins around the image
)
Fig_6B <- arrangeGrob(
  grobs = list(rasterGrob(img_6B, interpolate = TRUE)),
  top = textGrob("B.", x = 0.05, y = 0.95, just = c("left", "top"), gp = gpar(fontsize = 14, fontface = "bold")),
  padding = unit(c(-0.5, -0.5, -0.5, -0.5), "lines")
)
Fig_6C <- arrangeGrob(
  grobs = list(rasterGrob(img_6C, interpolate = TRUE)),
  top = textGrob("C.", x = 0.05, y = 0.95, just = c("left", "top"), gp = gpar(fontsize = 14, fontface = "bold")),
  padding = unit(c(-0.5, -0.5, -0.5, -0.5), "lines")
)
Fig_6D <- arrangeGrob(
  grobs = list(rasterGrob(img_6D, interpolate = TRUE)),
  top = textGrob("D.", x = 0.05, y = 0.95, just = c("left", "top"), gp = gpar(fontsize = 14, fontface = "bold")),
  padding = unit(c(-0.5, -0.5, -0.5, -0.5), "lines")
)
Fig_6E <- arrangeGrob(
  grobs = list(rasterGrob(img_6E, interpolate = TRUE)),
  top = textGrob("E.", x = 0.05, y = 0.95, just = c("left", "top"), gp = gpar(fontsize = 14, fontface = "bold")),
  padding = unit(c(-0.5, -0.5, -0.5, -0.5), "lines")
)
Fig_6F <- arrangeGrob(
  grobs = list(rasterGrob(img_6F, interpolate = TRUE)),
  top = textGrob("F.", x = 0.05, y = 0.95, just = c("left", "top"), gp = gpar(fontsize = 14, fontface = "bold")),
  padding = unit(c(-0.5, -0.5, -0.5, -0.5), "lines")
)
Fig_6G <- arrangeGrob(
  grobs = list(rasterGrob(img_6G, interpolate = TRUE)),
  top = textGrob("G.", x = 0.05, y = 0.95, just = c("left", "top"), gp = gpar(fontsize = 14, fontface = "bold")),
  padding = unit(c(-0.5, -0.5, -0.5, -0.5), "lines")
)
Fig_6H <- arrangeGrob(
  grobs = list(rasterGrob(img_6H, interpolate = TRUE)),
  top = textGrob("H.", x = 0.05, y = 0.95, just = c("left", "top"), gp = gpar(fontsize = 14, fontface = "bold")),
  padding = unit(c(-0.5, -0.5, -0.5, -0.5), "lines")
)
Fig_6I <- arrangeGrob(
  grobs = list(rasterGrob(img_6I, interpolate = TRUE)),
  top = textGrob("I.", x = 0.05, y = 0.95, just = c("left", "top"), gp = gpar(fontsize = 14, fontface = "bold")),
  padding = unit(c(-0.5, -0.5, -0.5, -0.5), "lines")
)
Fig_6J <- arrangeGrob(
  grobs = list(rasterGrob(img_6J, interpolate = TRUE)),
  top = textGrob("J.", x = 0.05, y = 0.95, just = c("left", "top"), gp = gpar(fontsize = 14, fontface = "bold")),
  padding = unit(c(-0.5, -0.5, -0.5, -0.5), "lines")
)



row1 <- arrangeGrob(Fig_6A, Fig_6B, Fig_6C, ncol = 3)
row2 <- arrangeGrob(Fig_6D, Fig_6E, Fig_6F, ncol = 3)
row3 <- arrangeGrob(Fig_6G, Fig_6H, Fig_6I, ncol = 3)

# Row 2: center 3 plots with spacing on both sides
row4 <- arrangeGrob(
  Fig_6J,
  ncol = 1,
  widths = unit(c(4), "null")
)     

# Combine all rows into final figure
Fig6 <- grid.arrange(
  row1, row2, row3, row4,
  ncol = 1,
  heights = unit(c(5, 5, 5, 5), "in")
)

ggsave("FiguresandstuffJuly2025/Fig6A-J.png", plot = Fig6, width = 15, height = 20, units = "in", dpi = 300, bg = "white")
