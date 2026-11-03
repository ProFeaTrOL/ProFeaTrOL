#### ADD EVE AND ALPHA MISSENSE INFORMATIONS ####
PREDICTION_THRESHOLD_DIRECTORY = "PATH/TO/PROFEATROL/Predictions_with_adapted_thresholds"

#USE GR37 == hg19
PATH_TO_ALPHA_EVE = "PATH/TO/PROFEATROL/DATA_WITH_AM_EVE"
OUTPUT_DIRECTORY = "PATH/TO/PROFEATROL/DATA_WITH_AM_EVE"




setwd(PATH_TO_ALPHA_EVE)
AM = read.table("AlphaMissense/AlphaMissense.tsv",sep = "\t",header = TRUE, quote = "")

AM_BAP1 = AM[AM$uniprot_id == "Q92560",]
AM_TP53 = AM[AM$uniprot_id == "P04637",]
AM_BRCA1 = AM[AM$uniprot_id == "P38398",]

EVE_BAP1 = read.table("EVE/BAP1_HUMAN.csv",sep = ",",header = TRUE,quote = '"')
EVE_TP53 = read.table("EVE/P53_HUMAN.csv",sep = ",",header = TRUE,quote = '"')
EVE_BRCA1 = read.table("EVE/BRCA1_HUMAN.csv",sep = ",",header = TRUE,quote = '"')



setwd(PREDICTION_THRESHOLD_DIRECTORY)

TRAINING_BAP1 = read.table("TRAINING_BAP1_final.tsv",sep = "\t",header = TRUE,quote = "")
VALIDATION_BAP1 = read.table("VALIDATION_BAP1_final.tsv",sep = "\t",header = TRUE,quote = "")
TESTING_BAP1 = read.table("TESTING_BAP1_final.tsv",sep = "\t",header = TRUE,quote = "")
TRAINING_BRCA1 = read.table("TRAINING_BRCA1_final.tsv",sep = "\t",header = TRUE,quote = "")
VALIDATION_BRCA1 = read.table("VALIDATION_BRCA1_final.tsv",sep = "\t",header = TRUE,quote = "")
TRAINING_TP53 = read.table("TRAINING_TP53_final.tsv",sep = "\t",header = TRUE,quote = "")
VALIDATION_TP53 = read.table("VALIDATION_TP53_final.tsv",sep = "\t",header = TRUE,quote = "")


TESTING_BAP1 = TESTING_BAP1[!(TESTING_BAP1$VARIANT %in% TRAINING_BAP1$VARIANT),]


Prepare_EVE = function(DATA){
  DATA$VARIANT = paste(DATA$wt_aa,DATA$position,DATA$mt_aa,sep = "")
  DATA$EVE = DATA$EVE_classes_75_pct_retained_ASM
  DATA$EVE_proba = DATA$EVE_scores_ASM
  
  DATA = DATA[c("VARIANT","EVE","EVE_proba")]
  DATA$EVE[DATA$EVE == "Pathogenic"] = "DELETERIOUS"     #Uncertain
  DATA$EVE[DATA$EVE == "Benign"] = "BENIGN"
  DATA$EVE[DATA$EVE == ""] = "Unknown"
  DATA$EVE[DATA$EVE == "Uncertain"] = "Unknown"
  
  DATA = DATA[!duplicated(DATA$VARIANT),]
  DATA$EVE_proba[is.na(DATA$EVE_proba)] = 0.5 ##############################

  return(DATA)
}


Prepare_AM = function(DATA){
  DATA$VARIANT = DATA$protein_variant
  DATA$AM = DATA$am_class
  DATA$AM_proba = DATA$am_pathogenicity
  
  DATA = DATA[c("VARIANT","AM","AM_proba")]
  DATA$AM[DATA$AM == "likely_pathogenic"] = "DELETERIOUS"       #ambiguous
  DATA$AM[DATA$AM == "likely_benign"] = "BENIGN"
  DATA$AM[DATA$AM == "pathogenic"] = "DELETERIOUS"       #ambiguous
  DATA$AM[DATA$AM == "benign"] = "BENIGN"
  
  DATA$AM[DATA$AM == "ambiguous"] = "Unknown"
  
  DATA = DATA[!duplicated(DATA$VARIANT),]
  
  return(DATA)
}


AM_BAP1 = Prepare_AM(AM_BAP1)
AM_TP53 = Prepare_AM(AM_TP53)
AM_BRCA1 = Prepare_AM(AM_BRCA1)

EVE_BAP1 = Prepare_EVE(EVE_BAP1)
EVE_TP53 =  Prepare_EVE(EVE_TP53)
EVE_BRCA1 =  Prepare_EVE(EVE_BRCA1)


#################################################################################
#################################################################################


TRAINING_BAP1 = merge(TRAINING_BAP1,AM_BAP1,by = "VARIANT",all.x = TRUE,all.y = FALSE)
VALIDATION_BAP1 = merge(VALIDATION_BAP1,AM_BAP1,by = "VARIANT",all.x = TRUE,all.y = FALSE)
TESTING_BAP1 = merge(TESTING_BAP1,AM_BAP1,by = "VARIANT",all.x = TRUE,all.y = FALSE)
TRAINING_BRCA1 = merge(TRAINING_BRCA1,AM_BRCA1,by = "VARIANT",all.x = TRUE,all.y = FALSE)
VALIDATION_BRCA1 = merge(VALIDATION_BRCA1,AM_BRCA1,by = "VARIANT",all.x = TRUE,all.y = FALSE)
TRAINING_TP53 = merge(TRAINING_TP53,AM_TP53,by = "VARIANT",all.x = TRUE,all.y = FALSE)
VALIDATION_TP53 = merge(VALIDATION_TP53,AM_TP53,by = "VARIANT",all.x = TRUE,all.y = FALSE)

TRAINING_BAP1 = merge(TRAINING_BAP1,EVE_BAP1,by = "VARIANT",all.x = TRUE,all.y = FALSE)
VALIDATION_BAP1 = merge(VALIDATION_BAP1,EVE_BAP1,by = "VARIANT",all.x = TRUE,all.y = FALSE)
TESTING_BAP1 = merge(TESTING_BAP1,EVE_BAP1,by = "VARIANT",all.x = TRUE,all.y = FALSE)
TRAINING_BRCA1 = merge(TRAINING_BRCA1,EVE_BRCA1,by = "VARIANT",all.x = TRUE,all.y = FALSE)
VALIDATION_BRCA1 = merge(VALIDATION_BRCA1,EVE_BRCA1,by = "VARIANT",all.x = TRUE,all.y = FALSE)
TRAINING_TP53 = merge(TRAINING_TP53,EVE_TP53,by = "VARIANT",all.x = TRUE,all.y = FALSE)
VALIDATION_TP53 = merge(VALIDATION_TP53,EVE_TP53,by = "VARIANT",all.x = TRUE,all.y = FALSE)




setwd(OUTPUT_DIRECTORY)

write.table(TRAINING_BAP1,"TRAINING_BAP1_final.tsv",sep = "\t",row.names = FALSE,quote = FALSE)
write.table(VALIDATION_BAP1,"VALIDATION_BAP1_final.tsv",sep = "\t",row.names = FALSE,quote = FALSE)
write.table(TESTING_BAP1,"TESTING_BAP1_final.tsv",sep = "\t",row.names = FALSE,quote = FALSE)
write.table(TRAINING_BRCA1,"TRAINING_BRCA1_final.tsv",sep = "\t",row.names = FALSE,quote = FALSE)
write.table(VALIDATION_BRCA1,"VALIDATION_BRCA1_final.tsv",sep = "\t",row.names = FALSE,quote = FALSE)
write.table(TRAINING_TP53,"TRAINING_TP53_final.tsv",sep = "\t",row.names = FALSE,quote = FALSE)
write.table(VALIDATION_TP53,"VALIDATION_TP53_final.tsv",sep = "\t",row.names = FALSE,quote = FALSE)



