As neXtProt online database isn't accessible anymore, all information needed to be taken from a downloaded mirror of the database (accessible via https://zenodo.org/records/14163588).

####   PARSE_NEXTPROT.sh  #####
is a bash script, that uses as input  "nextprot_ch_interest.ttl" which can be one of the chx reported in ttl in neXtProt_release_2023-09-11/neXtProt release 2023-09-11/rdf/ttl (e.g. nextprot_chromosome_03.ttl).

and gives as output a parsed file in tsv format named "output.tsv" containing positional informations of interest.

###############################

#### CLEAN_PARSED_FEATURES.R ##


This R file takes as input the parsed file created above (output.tsv) for ch17 and ch03 (respectively renamed "nextprot_chx_17.tsv" and "nextprot_chx_03.tsv".

It extracts interesting positional informations for TP53, BAP1 and BRCA1.

Its outputs are the files "BAP1_nextprot_features.tsv", "BRCA1_nextprot_features.tsv" and "TP53_nextprot_features.tsv".
