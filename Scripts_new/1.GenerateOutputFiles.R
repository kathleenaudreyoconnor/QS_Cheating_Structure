library(stringr)
library(ggplot2)
library(spatstat)
library(tidyverse)
library(rstatix)
library(ggsignif)
library(ggpubr)
library(data.table)

rm(list = ls())

############################################################################
##################Define Main Data Output Function##########################
############################################################################

generate_output <- function(R, G) {
  
  # Process Red (R) and Green (G) data frames
  dfR1 <- R %>%
    mutate(col = LOCATION %>% str_sub(4, -2)) %>%
    separate(col, c("X", "Y"), sep = "\\s", convert = TRUE) %>%
    mutate(
      Y = Y %>% str_sub(3, -1),
      color = "red"
    )
  
  dfG1 <- G %>%
    mutate(col = LOCATION %>% str_sub(4, -2)) %>%
    separate(col, c("X", "Y"), sep = "\\s", convert = TRUE) %>%
    mutate(
      Y = Y %>% str_sub(3, -1),
      color = "green"
    )
  
  # Define box size based on image size
  bb <- box3(
    xrange = c(0, 134.95),
    yrange = c(0, 134.95),
    zrange = c(1, 11)
  )
  
  # Combine data and split by experiment and color
  dfA   <- bind_rows(dfR1, dfG1)
  dfA_1 <- split(dfA, dfA$EXPERIMENT)
  dfA_2 <- lapply(dfA_1, function(x) split(x, x$color))
  
  output <- tibble()
  
  for (i in seq_along(dfA_2)) {
    loopEnv <- new.env()
    
    for (color in names(dfA_2[[i]])) {
      dist.pp3 <- pp3(as.numeric(dfA_2[[i]][[color]]$X),
                      as.numeric(dfA_2[[i]][[color]]$Y),
                      as.numeric(dfA_2[[i]][[color]]$POSITION), bb)
      
      assign(paste(color, "dist.pp3", sep = "_"), dist.pp3, envir = loopEnv)
      assign(paste(color, "nndist",   sep = "_"), nndist.pp3(dist.pp3, k = 1), envir = loopEnv)
    }
    
    # Cross distances in both directions
    x_RtoG <- nncross.pp3(loopEnv$red_dist.pp3,   loopEnv$green_dist.pp3, k = 1)$dist  # n_red values
    x_GtoR <- nncross.pp3(loopEnv$green_dist.pp3, loopEnv$red_dist.pp3,   k = 1)$dist  # n_green values
    
    exp_name <- names(dfA_2)[i]
    
    newdf <- bind_rows(
      tibble(type = "red",          dist = loopEnv$red_nndist),
      tibble(type = "green",        dist = loopEnv$green_nndist),
      tibble(type = "cross_R_to_G", dist = x_RtoG),
      tibble(type = "cross_G_to_R", dist = x_GtoR)
    ) %>%
      mutate(
        Names      = exp_name,
        Experiment = exp_name,
        Treatment  = str_sub(exp_name, 1, str_locate(exp_name, "_")[1] - 1),
        RedCount   = nrow(dfA_2[[i]]$red),
        GreenCount = nrow(dfA_2[[i]]$green)
      )
    
    output <- bind_rows(output, newdf)
    gc()
  }
  
  return(output)
}

############################################################################
################Read in Files & Call Functions##############################
############################################################################

################## Controls First ##########################################

############################################################################
###########################pao1 vs ssg OS-CAA###############################
############################################################################
#missing headers, not sure why, need to add in
R <- read.csv("csv_files_useme/controls/ssgvspao1_oscaa_mCherry.csv", header = FALSE)
G <- read.csv("csv_files_useme/controls/ssgvspao1_oscaa_gfp.csv", header = FALSE)

# Define new column names
new_colnames <- c('NAME', 'ASSOCIATION', 'EXPERIMENT', 'IMAGE', 'LOCATION', 'POSITION', 'ZSCORE')

# Assign new column names to both data frames
colnames(R) <- new_colnames
colnames(G) <- new_colnames

#call on function to generate main output data file
output_oscaa_controls <- generate_output(R, G)

#rename treatment for graphing and tables
output_oscaa_controls$Treatment <- gsub("ssg", "Asocial: Δssg GFP-Δssg mCherry", output_oscaa_controls$Treatment)
output_oscaa_controls$Treatment <- gsub("PAO1", "Asocial: PAO1 GFP-PAO1 mCherry", output_oscaa_controls$Treatment)
output_oscaa_controls$Treatment <- gsub("5050mix", "Asocial: PAO1 GFP-Δssg mCherry", output_oscaa_controls$Treatment)


#save output & ttest files as csv
write.csv(output_oscaa_controls,"oscaa_controls_output.csv")


#remove R & G data files from R environment
rm(R, G)

############################################################################
#############################pao1 vs ssg QSM2##############################
############################################################################
R <- read.csv("csv_files_useme/controls/pao1vsssg_qsm2_june2023_mC.csv", sep=",", header = TRUE)
G <- read.csv("csv_files_useme/controls/pao1vsssg_qsm2_june2023_gfp.csv", header = TRUE)

#call on function to generate main output data file
output_qsm2_controls <- generate_output(R, G)

#rename treatment for graphing and tables
output_qsm2_controls$Treatment <- gsub("ssggfpmC", "Social: Δssg GFP-Δssg mCherry", output_qsm2_controls$Treatment)
output_qsm2_controls$Treatment <- gsub("pao1gfpmC", "Social: PAO1 GFP-PAO1 mCherry", output_qsm2_controls$Treatment)
output_qsm2_controls$Treatment <- gsub("5050pao1gfp-ssgmC", "Social: PAO1 GFP-Δssg mCherry", output_qsm2_controls$Treatment)

#save output & ttest files as csv
write.csv(output_qsm2_controls,"qsm2_controls_output.csv")


#remove R & G data files from R environment
rm(R, G)

############################################################################
###########################pao1 vs wbpL QSM2################################
############################################################################
R <- read.csv("csv_files_useme/controls/12022022_wbpLvspao1_mCherry.csv", header = TRUE)
G <- read.csv("csv_files_useme/controls/12022022_wbpLvspao1_gfp.csv", header = TRUE)

#call on function to generate main output data file
output_qsm2_wbpLcontrols <- generate_output(R, G)

#rename treatment for graphing and tables
output_qsm2_wbpLcontrols$Treatment <- gsub("m9m-bsa-wbpL", "Social: ΔwbpL GFP-ΔwbpL mCherry", output_qsm2_wbpLcontrols$Treatment)
output_qsm2_wbpLcontrols$Treatment <- gsub("m9m-bsa-pao1", "Social: PAO1 GFP-PAO1 mCherry (wbpL experiment version)", output_qsm2_wbpLcontrols$Treatment)
output_qsm2_wbpLcontrols$Treatment <- gsub("m9m-bsa-pao1gfpwbpLmC", "Social: PAO1 GFP-ΔwbpL mCherry", output_qsm2_wbpLcontrols$Treatment)


#save output & ttest files as csv
write.csv(output_qsm2_wbpLcontrols,"qsm2_wbpLcontrols_output.csv")

#remove R & G data files from R environment
rm(R, G)


######################### Read in Experimental Files #######################


############################################################################
############################OS Cheats All###################################
############################################################################
R <- read.csv("csv_files_useme/oscaa_cheats/06082022_oscaacheats_mCherry.csv")
G <- read.csv("csv_files_useme/oscaa_cheats/06082022_oscaacheats_gfp.csv")

#call on function to generate main output data file
output_oscaa_cheats <- generate_output(R, G)

#unique <- unique(output_oscaa_cheats$Treatment)

#rename treatment for graphing and tables

output_oscaa_cheats$Treatment <- recode(output_oscaa_cheats$Treatment,
                                        "pao150-50lasRrhlR"    = "Asocial: PAO1 GFP-PAO1ΔlasRΔrhlR mCherry",
                                        "pao150-50lasRrhlRssg" = "Asocial: PAO1 GFP-ΔssgΔlasRΔrhlR mCherry",
                                        "ssg50-50lasRrhlRssg"  = "Asocial: Δssg GFP-ΔssgΔlasRΔrhlR mCherry",
                                        "ssg50-50lasRrhlR"     = "Asocial: Δssg GFP-PAO1ΔlasRΔrhlR mCherry")

#save output & ttest files as csv
write.csv(output_oscaa_cheats,"os_cheats_output.csv")

#remove R & G data files from R environment
rm(R, G)

############################################################################
########################## QSM2 Cheats #####################################
############################################################################
#exclude tryptone & pk results
#read in pk next

#R1/G1 = pao1 vs lasRrhlR

#mixed imaging day contains contains non pk pao1 vs lasRrhlR
R1a <- read.csv("csv_files_useme/cheating&pk/mixedimaging02092023_mC.csv")
G1a <- read.csv("csv_files_useme/cheating&pk/mixedimaging02092023_GFP.csv")

#keep only pao1 gfp vs lasRrhlRmc from mixed imaging
R1 <- R1a[grepl("pao1gfp50-50lasRrhlRmC-bsa1caa0.05", R1a$EXPERIMENT), ]
G1 <- G1a[grepl("pao1gfp50-50lasRrhlRmC-bsa1caa0.05", G1a$EXPERIMENT), ]

#R2/G2 = ssg vs lasRrhlRssg
R2a <- read.csv("csv_files_useme/cheating&pk/ssggfpvslasRrhlRssg03022023-mC.csv")
G2a <- read.csv("csv_files_useme/cheating&pk/ssggfpvslasRrhlRssg03022023-gfp.csv")

#keep only 50:50 data
R2 <- R2a[grepl("ssggfp50-50lasRrhlRssgmC-bsa1caa0.05", R2a$EXPERIMENT), ]
G2 <- G2a[grepl("ssggfp50-50lasRrhlRssgmC-bsa1caa0.05", G2a$EXPERIMENT), ]

#R3/G3 = ssg vs lasRrhlR
R3a <- read.csv("csv_files_useme/cheating&pk/ssggfplasRrhlRmC_bsa1caa0.05_mCherry.csv")
G3a <- read.csv("csv_files_useme/cheating&pk/ssggfplasRrhlRmC_bsa1caa0.05_gfp.csv")

#keep only 50:50 data
R3 <- R3a[grepl("ssggfp50-50lasRrhlRmC-bsa1caa0.05", R3a$EXPERIMENT), ]
G3 <- G3a[grepl("ssggfp50-50lasRrhlRmC-bsa1caa0.05", G3a$EXPERIMENT), ]

#R4/G4 = pao1 vs lasRrhlRssg
R4a <- read.csv("csv_files_useme/cheating&pk/pao1gfplasRrhlRssgmC_01262023_mC.csv")
G4a <- read.csv("csv_files_useme/cheating&pk/pao1gfplasRrhlRssgmC_01262023_gfp.csv")

#keep only 50:50 data
R4 <- R4a[grepl("pao1gfp50-50lasRrhlRssg-bsa1caa0.05", R4a$EXPERIMENT), ]
G4 <- G4a[grepl("pao1gfp50-50lasRrhlRssg-bsa1caa0.05", G4a$EXPERIMENT), ]

R <- rbind(R1,R2,R3,R4)
G <- rbind(G1,G2,G3,G4)

#a <- unique(R$EXPERIMENT) #there should be 24
#b <- unique(G$EXPERIMENT) #there should be 24

#remove intermediate R and G files
rm(R1,R1a,R2,R2a,R3,R3a,R4,R4a,G1,G1a,G2,G2a,G3,G3a,G4,G4a)

#call on function to generate main output data file
output_qsm2_cheats <- generate_output(R, G)

#rename treatment for graphing and tables
output_qsm2_cheats$Treatment <- gsub("pao1gfp50-50lasRrhlRmC-bsa1caa0.05", 
                                     "Social: PAO1 GFP-PAO1ΔlasRΔrhlR mCherry", output_qsm2_cheats$Treatment)
output_qsm2_cheats$Treatment <- gsub("pao1gfp50-50lasRrhlRssg-bsa1caa0.05", 
                                     "Social: PAO1 GFP-ΔssgΔlasRΔrhlR mCherry", output_qsm2_cheats$Treatment)
output_qsm2_cheats$Treatment <- gsub("ssggfp50-50lasRrhlRssgmC-bsa1caa0.05", 
                                     "Social: Δssg GFP-ΔssgΔlasRΔrhlR mCherry", output_qsm2_cheats$Treatment)
output_qsm2_cheats$Treatment <- gsub("ssggfp50-50lasRrhlRmC-bsa1caa0.05", 
                                     "Social: Δssg GFP-PAO1ΔlasRΔrhlR mCherry", output_qsm2_cheats$Treatment)


#save output & ttest files as csv
write.csv(output_qsm2_cheats,"qsm2_cheats_output.csv")


#remove R & G data files from R environment
rm(R, G)

############################################################################
############################ QSM2 pk 0.5 Cheats ############################
############################################################################

#code in progress

#R1/G1 = pao1 vs lasRrhlR

R1a <- read.csv("csv_files_useme/cheating&pk/pao1gfplasRrhlRmC_02012023_mC.csv")[,-8]
G1a <- read.csv("csv_files_useme/cheating&pk/pao1gfplasRrhlRmC_02012023_gfp.csv")[,-8]

#keep only pk test from pao1 gfp vs lasRrhlRmc imaging
R1 <- R1a[grepl("pao1gfp50-50lasRrhlRmC-pk0.5", R1a$EXPERIMENT), ]
G1 <- G1a[grepl("pao1gfp50-50lasRrhlRmC-pk0.5", G1a$EXPERIMENT), ]

#R2/G2 = ssg vs lasRrhlRssg
R2a <- read.csv("csv_files_useme/cheating&pk/ssggfpvslasRrhlRssg03022023-mC.csv")[,-8]
G2a <- read.csv("csv_files_useme/cheating&pk/ssggfpvslasRrhlRssg03022023-gfp.csv")[,-8]

#keep only pk data
R2 <- R2a[grepl("ssggfp50-50lasRrhlRssgmC-pk0.5", R2a$EXPERIMENT), ]
G2 <- G2a[grepl("ssggfp50-50lasRrhlRssgmC-pk0.5", G2a$EXPERIMENT), ]

#R3/G3 = ssg vs lasRrhlR
R3a <- read.csv("csv_files_useme/cheating&pk/ssggfplasRrhlRmC_pk_mCherry.csv")[,-8]
G3a <- read.csv("csv_files_useme/cheating&pk/ssggfplasRrhlRmC_pk_gfp.csv")[,-8]

#keep only 0.5 ug/mL pk data
R3 <- R3a[grepl("ssggfp50-50lasRrhlRmC-pk0.5", R3a$EXPERIMENT), ]
G3 <- G3a[grepl("ssggfp50-50lasRrhlRmC-pk0.5", G3a$EXPERIMENT), ]

#R4/G4 = pao1 vs lasRrhlRssg
R4a <- read.csv("csv_files_useme/cheating&pk/pao1gfp-lasRrhlRssgmC-pk_mC.csv", header = FALSE)
G4a <- read.csv("csv_files_useme/cheating&pk/pao1gfp-lasRrhlRssgmC-pk_gfp.csv", header = FALSE)

#dumb formatting but necessary!

process_dataframe <- function(df,df1) {
  # Set the first row as column names and remove it from the data
  colnames(df) <- df[1, ]
  df <- df[-1, ]
  # Concatenate EXPERIMENT and IMAGE columns with a separator
  df$EXPERIMENT <- paste(df$EXPERIMENT, df$IMAGE, sep = "")
  # Concatenate LOCATION and POSITION columns with a separator
  df$IMAGE <- paste(df$LOCATION, df$POSITION, sep = "")
  # Copy ZSCORE column values into LOCATION column
  df$LOCATION <- paste(df$ZSCORE)
  # Rename column 8 to "Replace_Position" and update POSITION
  colnames(df)[8] <- "Replace_Position"
  df$POSITION <- paste(df$Replace_Position)
  # Rename column 9 to "Replace_Zscore" and update ZSCORE
  colnames(df)[9] <- "Replace_Zscore"
  df$ZSCORE <- paste(df$Replace_Zscore)
  # Select and return the required columns
  DF <- df %>% select(NAME, ASSOCIATION, EXPERIMENT, IMAGE, LOCATION, POSITION, ZSCORE)
  
  assign(df1, DF, envir = .GlobalEnv)
}

#Run all the function
process_dataframe(R4a, "R4b")
process_dataframe(G4a, "G4b")

#keep only 50:50 data
R4 <- R4b[grepl("pao1gfp50-50lasRrhlRssg-pk0.5", R4b$EXPERIMENT), ]
G4 <- G4b[grepl("pao1gfp50-50lasRrhlRssg-pk0.5", G4b$EXPERIMENT), ]


R <- rbind(R1,R2,R3,R4)
G <- rbind(G1,G2,G3,G4)

#a <- unique(R$EXPERIMENT) #there should be 24
#b <- unique(G$EXPERIMENT) #there should be 24

rm(R1,R1a,R2,R2a,R3,R3a,R4,R4a,G1,G1a,G2,G2a,G3,G3a,G4,G4a)

#call on function to generate main output data file
output_qsm2_pk_cheats <- generate_output(R, G)

unique <- unique(output_qsm2_pk_cheats$Treatment)

#rename treatment for graphing and tables
output_qsm2_pk_cheats$Treatment <- gsub("pao1gfp50-50lasRrhlRmC-pk0.5", 
                                     "PK: PAO1 GFP-PAO1ΔlasRΔrhlR mCherry", output_qsm2_pk_cheats$Treatment)
output_qsm2_pk_cheats$Treatment <- gsub("pao1gfp50-50lasRrhlRssg-pk0.5", 
                                     "PK: PAO1 GFP-ΔssgΔlasRΔrhlR mCherry", output_qsm2_pk_cheats$Treatment)
output_qsm2_pk_cheats$Treatment <- gsub("ssggfp50-50lasRrhlRssgmC-pk0.5", 
                                     "PK: Δssg GFP-ΔssgΔlasRΔrhlR mCherry", output_qsm2_pk_cheats$Treatment)
output_qsm2_pk_cheats$Treatment <- gsub("ssggfp50-50lasRrhlRmC-pk0.5", 
                                     "PK: Δssg GFP-PAO1ΔlasRΔrhlR mCherry", output_qsm2_pk_cheats$Treatment)

#save output & ttest files as csv
write.csv(output_qsm2_pk_cheats,"qsm2_pk_cheats_output.csv")


#remove R & G data files from R environment
rm(R, G)


