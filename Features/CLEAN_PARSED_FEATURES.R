library(stringr)
setwd("PATH/TO/FILE/neXtProt_release_2023-09-11/neXtProt release 2023-09-11/rdf/ttl")
OUTPUTS = "PATH/TO/PROFEATROL/Features"

ch17 = read.table("nextprot_chx_17.tsv",sep = "\t",header = TRUE,quote = "") ## Theses are the "output.tsv" created by the bash script "PARSE_NEXTPROT.sh"
ch03 = read.table("nextprot_chx_03.tsv",sep = "\t",header = TRUE,quote = "")




SHAPE_CORRECTLY <- function(DATA){
  
  DATA$isoform <- str_extract(DATA$isoform, '(?<=isoform:).*?(?=:)')
  
  DATA$type <- str_extract(DATA$type, '(?<=a:).*?(?=;)')
  
  DATA$annotation_id <- str_extract(DATA$annotation_id, '(?<=\").*?(?=\")')
  DATA$comment <- str_extract(DATA$comment, '(?<=\").*?(?=\")')
  
  DATA$start <- str_extract(DATA$start, '(?<=\").*?(?=\")')
  DATA$end <- str_extract(DATA$end, '(?<=\").*?(?=\")')
  
  DATA = DATA[!is.na(DATA$start),]
  
  return(DATA)
}

Shaped_ch03 = SHAPE_CORRECTLY(ch03)
Shaped_ch17 = SHAPE_CORRECTLY(ch17)

p53 = Shaped_ch17[Shaped_ch17$isoform == "NX_P04637-1",]
brca1 = Shaped_ch17[Shaped_ch17$isoform == "NX_P38398-1",]
bap1 = Shaped_ch03[Shaped_ch03$isoform == "NX_Q92560-1",]


test_interesting_feature <- function(test){
  test = test[!test$type == "Variant",]
  test = test[!test$type == "PeptideMapping",]
  test = test[!test$type == "SrmPeptideMapping",]
  test = test[!test$type == "AntibodyMapping",]
  test = test[!test$type == "PdbMapping",]
  return(test)}

setwd(OUTPUTS)
write.table(bap1,"BAP1_nextprot_features.tsv",sep = "\t",row.names = FALSE,quote = FALSE)
write.table(brca1,"BRCA1_nextprot_features.tsv",sep = "\t",row.names = FALSE,quote = FALSE)
write.table(p53,"TP53_nextprot_features.tsv",sep = "\t",row.names = FALSE,quote = FALSE)

