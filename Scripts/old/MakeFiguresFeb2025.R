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


# Create labeled graphical objects (grobs) for each image with margins
Fig_1A <- arrangeGrob(
  grobs = list(rasterGrob(img_1A, interpolate = TRUE)),
  top = textGrob("A. PAO1 GFP", x = 0.05, y = 0.95, just = c("left", "top"), gp = gpar(fontsize = 14, fontface = "bold")),
  padding = unit(c(-0.5, -0.5, -0.5, -0.5), "lines")  # Add margins around the image
)
Fig_1B <- arrangeGrob(
  grobs = list(rasterGrob(img_1B, interpolate = TRUE)),
  top = textGrob("B. ∆ssg GFP", x = 0.05, y = 0.95, just = c("left", "top"), gp = gpar(fontsize = 14, fontface = "bold")),
  padding = unit(c(-0.5, -0.5, -0.5, -0.5), "lines")
)
Fig_1C <- arrangeGrob(
  grobs = list(rasterGrob(img_1C, interpolate = TRUE)),
  top = textGrob("C. PAO1 mCherry", x = 0.05, y = 0.95, just = c("left", "top"), gp = gpar(fontsize = 14, fontface = "bold")),
  padding = unit(c(-0.5, -0.5, -0.5, -0.5), "lines")
)
Fig_1D <- arrangeGrob(
  grobs = list(rasterGrob(img_1D, interpolate = TRUE)),
  top = textGrob("D. ∆ssg mCherry", x = 0.05, y = 0.95, just = c("left", "top"), gp = gpar(fontsize = 14, fontface = "bold")),
  padding = unit(c(-0.5, -0.5, -0.5, -0.5), "lines")
)


# Arrange the images in a 2x3 grid with reduced space between rows
Fig1 <- grid.arrange(
  Fig_1A, Fig_1B, Fig_1C, Fig_1D, 
  ncol = 2, nrow = 2,
  widths = unit(c(5, 5), "in"),  # Adjust column widths
  heights = unit(c(5, 5), "in"),  # Reduce space between rows
  padding = unit(c(0, 0, 0, 0), "in")  # Reduce padding around the plot
)

#save Fig 1
ggsave("figuresFeb2025/Fig1A-D.png", plot = Fig1, width = 10, height = 10.5, units = "in", dpi = 300, bg = "white")



#Make Figure 2
img_2A <- readTIFF("MakeFigures/Figure1Components/PAO1_rep3_image2.tif")
img_2B <- readTIFF("MakeFigures/Figure1Components/ssg_rep2_image2 2.tif")
img_2C <- readTIFF("MakeFigures/Figure1Components/5050mix_rep3_image1.tif")
img_2D <- readPNG(file.path("MakeFigures/Figure1Components/Density_Plot_Treatment_Asocial: PAO1 GFP-PAO1 mCherry.png"))
img_2E <- readPNG(file.path("MakeFigures/Figure1Components/Density_Plot_Treatment_Asocial: Δssg GFP-Δssg mCherry.png"))
img_2F <- readPNG(file.path("MakeFigures/Figure1Components/Density_Plot_Treatment_Asocial: PAO1 GFP-Δssg mCherry.png"))
img_2G <- readPNG(file.path("MakeFigures/Figure1Components/asocial_controls_boxplot.png"))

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



Fig2 <- grid.arrange(
  Fig_2A, Fig_2B, Fig_2C, 
  Fig_2D,Fig_2E, Fig_2F,
  Fig_2G,
  layout_matrix = rbind(
    c(1, 2, 3,7),  # Row 1
    c(4, 5, 6,7)  # Row 2
  ),
  widths = unit(c(5, 5, 5,10), "in"),  # Adjust column widths for A-L
  heights = unit(c(5, 5), "in")  # Adjust row heights, with M larger
)

# Save the figure
ggsave("figuresFeb2025/Fig2A-G.png", plot = Fig2, width = 25, height = 10.5, units = "in", dpi = 300, bg = "white")




#make Figure 3
# Load the images
img_3A <- readTIFF("MakeFigures/Figure2Components/pao1gfpmC_rep1_image1.tif")
img_3B <- readTIFF("MakeFigures/Figure2Components/ssggfpmC_rep2_image1.tif")
img_3C <- readTIFF("MakeFigures/Figure2Components/5050pao1gfp-ssgmC_rep1_image2.tif")
img_3D <- readPNG(file.path("MakeFigures/Figure2Components/Density_Plot_Treatment_Social: PAO1 GFP-PAO1 mCherry.png"))
img_3E <- readPNG(file.path("MakeFigures/Figure2Components/Density_Plot_Treatment_Social: Δssg GFP-Δssg mCherry.png"))
img_3F <- readPNG(file.path("MakeFigures/Figure2Components/Density_Plot_Treatment_Social: PAO1 GFP-Δssg mCherry.png"))
img_3G <- readPNG(file.path("MakeFigures/Figure2Components/social_controls_boxplot.png"))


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

# Arrange the images in a 2x3 grid with reduced space between rows
Fig3 <- grid.arrange(
  Fig_3A, Fig_3B, Fig_3C, 
  Fig_3D,Fig_3E, Fig_3F,
  Fig_3G,
  layout_matrix = rbind(
    c(1, 2, 3,7),  # Row 1
    c(4, 5, 6,7)  # Row 2
  ),
  widths = unit(c(5, 5, 5,10), "in"),  # Adjust column widths for A-L
  heights = unit(c(5, 5), "in")  # Adjust row heights, with M larger
)

# Save the figure
ggsave("figuresFeb2025/Fig3A-G.png", plot = Fig3, width = 25, height = 10.5, units = "in", dpi = 300, bg = "white")

#Make Figure 4
# Load the images
img_4A <- readTIFF("MakeFigures/Figure3Components/pao150-50lasRrhlR_rep3_image1.tif")
img_4B <- readTIFF("MakeFigures/Figure3Components/ssg50-50lasRrhlRssg_rep2_image1.tif")
img_4C <- readTIFF("MakeFigures/Figure3Components/pao150-50lasRrhlRssg_rep3_image1.tif")
img_4D <- readTIFF("MakeFigures/Figure3Components/ssg50-50lasRrhlR_rep2_image1.tif")
img_4E <- readPNG(file.path("MakeFigures/Figure3Components/Density_Plot_Treatment_Asocial: PAO1 GFP-PAO1ΔlasRΔrhlR mCherry.png"))
img_4F <- readPNG(file.path("MakeFigures/Figure3Components/Density_Plot_Treatment_Asocial: Δssg GFP-ΔssgΔlasRΔrhlR mCherry.png"))
img_4G <- readPNG(file.path("MakeFigures/Figure3Components/Density_Plot_Treatment_Asocial: PAO1 GFP-ΔssgΔlasRΔrhlR mCherry.png"))
img_4H <- readPNG(file.path("MakeFigures/Figure3Components/Density_Plot_Treatment_Asocial: Δssg GFP-ΔssgΔlasRΔrhlR mCherry.png"))
img_4I <- readPNG(file.path("boxplotsFeb2025/asocial_cheats_boxplot.png"))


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



Fig4 <- grid.arrange(
  Fig_4A, Fig_4B, Fig_4C, Fig_4D,
  Fig_4E, Fig_4F, Fig_4G, Fig_4H, 
  Fig_4I,
  layout_matrix = rbind(
    c(1, 2, 3,4),  # Row 1
    c(5, 6,7,8),
    c(9,9,9,9)# Row 2
  ),
  widths = unit(c(5, 5, 5,5), "in"),  # Adjust column widths for A-L
  heights = unit(c(5, 5,10), "in")  # Adjust row heights, with M larger
)

# Save the figure
ggsave("figuresFeb2025/Fig4A-I.png", plot = Fig4, width = 21, height = 20.5, units = "in", dpi = 300, bg = "white")




#Make Figure 5
# Load the images
img_5A <- readTIFF("MakeFigures/Figure4Components/pao1_rep1_image2.tif")
img_5B <- readTIFF("MakeFigures/Figure4Components/ssg_rep3_image2.tif")
img_5C <- readTIFF("MakeFigures/Figure4Components/lasRrhlRmC_rep1_image2.tif")
img_5D <- readTIFF("MakeFigures/Figure4Components/lasRrhlRssgmC_rep1_image2.tif")
img_5E <- readPNG(file.path("MakeFigures/Figure4Components/pktitationbargraph_08232023.png"))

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


Fig5 <- grid.arrange(
  Fig_5A, Fig_5B, Fig_5C, Fig_5D,
  Fig_5E,
  layout_matrix = rbind(
    c(1, 2, 3,4),  # Row 1
    c(5,5,5,5)# Row 2
  ),
  widths = unit(c(5, 5, 5,5), "in"),  # Adjust column widths for A-L
  heights = unit(c(5, 10), "in")  # Adjust row heights, with M larger
)

#save Fig 1
ggsave("figuresFeb2025/Fig5A-E.png", plot = Fig5, width = 20, height = 15, units = "in", dpi = 300, bg = "white")



#make figure 6
#social first, skip density plots
img_6A<- readTIFF("MakeFigures/Figure4Components/pao1gfp50-50lasRrhlRmC-bsa1caa0.05_rep1_image2.tif")
img_6B <- readTIFF("MakeFigures/Figure4Components/ssggfp50-50lasRrhlRssgmC-bsa1caa0.05_rep1_image2.tif")
img_6C <- readTIFF("MakeFigures/Figure4Components/pao1gfp50-50lasRrhlRssg-bsa1caa0.05_rep2_image2.tif")
img_6D <- readTIFF("MakeFigures/Figure4Components/ssggfp50-50lasRrhlRmC-bsa1caa0.05_rep3_image1.tif")
img_6E <- readPNG(file.path("boxplotsFeb2025/social_cheats_boxplot.png"))

#pk 2nd, skip density plots
img_6F <- readTIFF("MakeFigures/Figure5Components/pao1gfp50-50lasRrhlRmC-pk0.5_rep3_image1.tif")
img_6G <- readTIFF("MakeFigures/Figure5Components/ssggfp50-50lasRrhlRssgmC-pk0.5_rep2_image1.tif")
img_6H <- readTIFF("MakeFigures/Figure5Components/pao1gfp50-50lasRrhlRssg-pk0.,5_rep2_image1.tif")
img_6I <- readTIFF("MakeFigures/Figure5Components/ssggfp50-50lasRrhlRmC-pk0.5_rep2_image1.tif")
img_6J <- readPNG(file.path("boxplotsFeb2025/pk_cheats_boxplot.png"))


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

# Arrange the images in a 2x3 grid with reduced space between rows
Fig6 <- grid.arrange(
  Fig_6A, Fig_6B, Fig_6C, Fig_6D,
  Fig_6E, Fig_6F, Fig_6G, Fig_6H, 
  Fig_6I, Fig_6J,
  layout_matrix = rbind(
    c(1, 2, 3,4),  # Row 1
    c(5,5,5,5),# Row 2
    c(6, 7, 8,9),  # Row 3
    c(10,10,10,10)# Row 2
  ),
  widths = unit(c(5, 5, 5,5), "in"),  # Adjust column widths for A-L
  heights = unit(c(5, 10,5,10), "in")  # Adjust row heights, with M larger
)


#save Fig 1
ggsave("figuresFeb2025/Fig6A-J.png", plot = Fig6, width = 20, height = 30, units = "in", dpi = 300, bg = "white")

#make figure 7
#Make Figure 6
# Load the images
img_7A <- readTIFF("MakeFigures/Figure6Components/pao1gfp100-1lasRrhlRmC-bsa1caa0.05_rep2_image2.tif")
img_7B <- readTIFF("MakeFigures/Figure6Components/pao1gfp10-1lasRrhlRmC-bsa1caa0.05_rep2_image1.tif")
img_7C <- readTIFF("MakeFigures/Figure6Components/pao1gfp50-50lasRrhlRmC-bsa1caa0.05_rep3_image1.tif")

img_7D <- readTIFF("MakeFigures/Figure6Components/ssggfp100-1lasRrhlRssgmC-bsa1caa0.05_rep2_image2.tif")
img_7E <- readTIFF("MakeFigures/Figure6Components/ssggfp10-1lasRrhlRssgmC-bsa1caa0.05_rep1_image1.tif")
img_7F <- readTIFF("MakeFigures/Figure6Components/ssggfp50-50lasRrhlRssgmC-bsa1caa0.05_rep3_image1.tif")

img_7G <- readTIFF("MakeFigures/Figure6Components/pao1gfp100-1lasRrhlRssg-bsa1caa0.05_rep2_image2.tif")
img_7H <- readTIFF("MakeFigures/Figure6Components/pao1gfp10-1lasRrhlRssg-bsa1caa0.05_rep3_image1.tif")
img_7I <- readTIFF("MakeFigures/Figure6Components/pao1gfp50-50lasRrhlRssg-bsa1caa0.05_rep2_image2.tif")

img_7J <- readTIFF("MakeFigures/Figure6Components/ssggfp100-1lasRrhlRmC-bsa1caa0.05_rep3_image1.tif")
img_7K <- readTIFF("MakeFigures/Figure6Components/ssggfp10-1lasRrhlRmC-bsa1caa0.05_rep2_image2.tif")
img_7L <- readTIFF("MakeFigures/Figure6Components/ssggfp50-50lasRrhlRmC-bsa1caa0.05_rep3_image1.tif")

img_7M <- readPNG(file.path("MakeFigures/Figure6Components/cheaterfitnesvsstarting.png"))


# Create labeled graphical objects (grobs) for each image with margins
Fig_7A <- arrangeGrob(
  grobs = list(rasterGrob(img_7A, interpolate = TRUE)),
  top = textGrob("A.", x = 0.05, y = 0.95, just = c("left", "top"), gp = gpar(fontsize = 14, fontface = "bold")),
  padding = unit(c(-0.5, -0.5, -0.5, -0.5), "lines")  # Add margins around the image
)
Fig_7B <- arrangeGrob(
  grobs = list(rasterGrob(img_7B, interpolate = TRUE)),
  top = textGrob("B.", x = 0.05, y = 0.95, just = c("left", "top"), gp = gpar(fontsize = 14, fontface = "bold")),
  padding = unit(c(-0.5, -0.5, -0.5, -0.5), "lines")
)
Fig_7C <- arrangeGrob(
  grobs = list(rasterGrob(img_7C, interpolate = TRUE)),
  top = textGrob("C.", x = 0.05, y = 0.95, just = c("left", "top"), gp = gpar(fontsize = 14, fontface = "bold")),
  padding = unit(c(-0.5, -0.5, -0.5, -0.5), "lines")
)
Fig_7D <- arrangeGrob(
  grobs = list(rasterGrob(img_7D, interpolate = TRUE)),
  top = textGrob("D.", x = 0.05, y = 0.95, just = c("left", "top"), gp = gpar(fontsize = 14, fontface = "bold")),
  padding = unit(c(-0.5, -0.5, -0.5, -0.5), "lines")
)
Fig_7E <- arrangeGrob(
  grobs = list(rasterGrob(img_7E, interpolate = TRUE)),
  top = textGrob("E.", x = 0.05, y = 0.95, just = c("left", "top"), gp = gpar(fontsize = 14, fontface = "bold")),
  padding = unit(c(-0.5, -0.5, -0.5, -0.5), "lines")
)
Fig_7F <- arrangeGrob(
  grobs = list(rasterGrob(img_7F, interpolate = TRUE)),
  top = textGrob("F.", x = 0.05, y = 0.95, just = c("left", "top"), gp = gpar(fontsize = 14, fontface = "bold")),
  padding = unit(c(-0.5, -0.5, -0.5, -0.5), "lines")
)
Fig_7G <- arrangeGrob(
  grobs = list(rasterGrob(img_7G, interpolate = TRUE)),
  top = textGrob("G.", x = 0.05, y = 0.95, just = c("left", "top"), gp = gpar(fontsize = 14, fontface = "bold")),
  padding = unit(c(-0.5, -0.5, -0.5, -0.5), "lines")
)
Fig_7H <- arrangeGrob(
  grobs = list(rasterGrob(img_7H, interpolate = TRUE)),
  top = textGrob("H.", x = 0.05, y = 0.95, just = c("left", "top"), gp = gpar(fontsize = 14, fontface = "bold")),
  padding = unit(c(-0.5, -0.5, -0.5, -0.5), "lines")
)
Fig_7I <- arrangeGrob(
  grobs = list(rasterGrob(img_7I, interpolate = TRUE)),
  top = textGrob("I.", x = 0.05, y = 0.95, just = c("left", "top"), gp = gpar(fontsize = 14, fontface = "bold")),
  padding = unit(c(-0.5, -0.5, -0.5, -0.5), "lines")
)
Fig_7J <- arrangeGrob(
  grobs = list(rasterGrob(img_7J, interpolate = TRUE)),
  top = textGrob("J.", x = 0.05, y = 0.95, just = c("left", "top"), gp = gpar(fontsize = 14, fontface = "bold")),
  padding = unit(c(-0.5, -0.5, -0.5, -0.5), "lines")
)
Fig_7K <- arrangeGrob(
  grobs = list(rasterGrob(img_7K, interpolate = TRUE)),
  top = textGrob("K.", x = 0.05, y = 0.95, just = c("left", "top"), gp = gpar(fontsize = 14, fontface = "bold")),
  padding = unit(c(-0.5, -0.5, -0.5, -0.5), "lines")
)
Fig_7L <- arrangeGrob(
  grobs = list(rasterGrob(img_7L, interpolate = TRUE)),
  top = textGrob("L.", x = 0.05, y = 0.95, just = c("left", "top"), gp = gpar(fontsize = 14, fontface = "bold")),
  padding = unit(c(-0.5, -0.5, -0.5, -0.5), "lines")
)
Fig_7M <- arrangeGrob(
  grobs = list(rasterGrob(img_7M, interpolate = TRUE)),
  top = textGrob("M.", x = 0.05, y = 0.95, just = c("left", "top"), gp = gpar(fontsize = 14, fontface = "bold")),
  padding = unit(c(-0.5, -0.5, -0.5, -0.5), "lines")
)


Fig7 <- grid.arrange(
  Fig_7A, Fig_7B, Fig_7C, 
  Fig_7D, Fig_7E, Fig_7F,
  Fig_7G, Fig_7H, Fig_7I, 
  Fig_7J, Fig_7K, Fig_7L,
  Fig_7M,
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
ggsave("figuresFeb2025/Fig7A-M.png", plot = Fig7, width = 15, height = 30, units = "in", dpi = 300, bg = "white")
