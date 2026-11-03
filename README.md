# ProFeaTrOL
*Protein Features Trained model for Oncogenicity Likelihood* (ProFeaTrOL) is a variant effect prediction model based on protein features (e.g. interacting regions, PTM sites,...) reported in knowledge bases (AlphaFold, neXtProt). This repository contains the R files used to create it.

__________________________________________________________________________________________________________


# This repository contains the following folders:

The folder ***Features*** contains neXtProt protein features (parsed and the original ones from the databases). Note, the "original" files of neXtProt were produced after filtering the database for positional informations for BAP1, TP53 and BRCA1 with the two small sripts (bash and R) contained in this folder.

The folder ***Input_files*** contains Waters et al and ClinVar's variants files, downloaded from the publication and ClinVar's repository.

The folder ***Structural DSSP data*** contains structural data (pdb) obtained from AlphaFold and the converted data after applying DSSP.

The folder ***ComParison_with_old_ClinVar*** contains clinvar's data from the year 2015 and the results of the analysis used in figure 5. NOTE: The file ***variant_summary.txt*** wasn't added to github (too heavy, ~90MB). It contains ClinVar's data from the year 2015 variants informations and can be accessed from the web page of ClinVar (*https://ftp.ncbi.nlm.nih.gov/pub/clinvar/tab_delimited/archive/2015/variant_summary_2015-02.txt.gz*).

The folder ***SIFT_PolyPhen2_outputs*** contains SIFT and PolyPhen-2 outputs (and input files), raw and with format adapted to ProFeaTrOL.

The folder ***Data_for_model*** contains the variants from Waters et al and ClinVar, and their associated features from neXtProt and AlphaFold, in a format suitable to run ProfeaTrOL.

The folder ***Predictions_raw*** contains raw predictions of the different ProFeaTrOL models.

The folder ***Output_models_saved*** contains the models (ProfeaTrOL,...) saved.

The folder ***Predictions*** contains aggregated raw predictions (different ProFeaTrOL models aggregated together).

The folder ***Predictions_with_adapted_thresholds*** contains predictions of the ProFeaTrOL models after adapting thresholds.

The folder ***DATA_WITH_AM_EVE*** contains predictions for BAP1, BRCA1 and TP53 from AlphaMissense and EVE as well as the tables containing variants from Waters et al and ClinVar including these predictions.


_____________________________________________________________________________________________________________

# Scripts:

The script ***Create Polyphen2 inputs*** was used to generate input files which can be used to run SIFT and PolyPhen-2.

The script ***Prepare and shape SIFT and PolyPhen2 outputs*** was used to shape SIFT and PolyPhen-2 outputs in a format suitable to run the rest of the model.

The script ***Prepare_data_am_eve*** is used to add AlphaMissense and EVE's predictions to the different tables containing variants.

The script ***Compare ML methods*** is used to compare different machine learning methods on the Waters et al dataset (all models are trained on the training set and applied to the validation set).

The script ***Prepare datasets tables for the model*** is used to shape the different datasets (ClinVar and Waters et al.) to extract the variants use to train and test the model.

The script ***Prepare Features*** is used to shape the different features from AlphaFold and neXtProt into matrix which were used in the model.

The script ***Create_model_ProFeat*** creates the models ProFeaTrOL, run them and save outputs.

The script ***Prepare predictions in datasets*** is used to aggregate the different predictions from the model.

The script ***Prediction with adapted threshold*** is used to adapt the threshold by which a variant is predicted as benign or deleterious based on optimal Younden's coefficients computed.

The script ***Comparison_clinvars_and_clinvar_vs_water*** is used to compare the results obtained on variants VUS in 2015 and non VUS in 2025 (figure 5).

The script ***Create_clinvar 2015 confusion matrix*** is used to create confusion matrix associated with figure 5.

The script ***Creation confusion matrix*** is used to create confusion matrix associated with figures 2,3 and 4.

The script ***Creation Figures*** is used to produce the majority of the figures.

The scripts ***Figure Heatmap*** and ***Figure heatmap no scores*** are used for figure 2C, S7 and S16 (note: only figures produced in Figure heatmap no scores were kept for the paper).

____________________________________________________________________________________________________________

# How to run the ProFeaTrOL workflow:

The PATH of the input and outputs files needs to be set to **PATH/TO/PROFEATROL/**

To run the ProFeaTrOL workflow:


You will need to run first ***Prepare and shape SIFT and PolyPhen2 outputs*** to obtain SIFT and PolyPhen-2 outputs in a suitable format.

You then need to run ***Prepare Features*** and ***Prepare datasets tables for the model*** to prepare the datasets variants and knowledge bases features in a suitable format.

***Create_model_ProFeat*** is then used to run the main ProFeaTrOL workflow. Its output files are aggregated by ***Prepare predictions in datasets*** and the thresholds are adapted and optimized with ***Prediction with adapted threshold***.

***Comparison_clinvars_and_clinvar_vs_water*** is used for figure 5's VUS analysis.

***Create_clinvar 2015 confusion matrix***, ***Creation confusion matrix***, ***Creation Figures***, ***Figure Heatmap*** and ***Figure heatmap no scores*** can then be used to create the different figures.


_____________________________________

# References :

**SIFT:** Pauline C Ng  et al. SIFT: Predicting amino acid changes that affect protein function. Nucleic Acids Res. 2003 Jul 1;31(13):3812-4. 

**PolyPhen-2:** Ivan A Adzhubei et al. A method and server for predicting damaging missense mutations. Nat Methods. 2010 Apr;7(4):248-9. 

**EVE:** Frazer, J., Notin, P., Dias, M. et al. Disease variant prediction with deep generative models of evolutionary data. Nature 599, 91–95 (2021). https://doi.org/10.1038/s41586-021-04043-8.

**AlphaMissense:** Jun Cheng et al. Accurate proteome-wide missense variant effect prediction with AlphaMissense. Science. 19 Sep 2023. Vol 381, Issue 6664. DOI: 10.1126/science.adg7492

**Waters et al:** Andrew J.Waters et al. Saturation genome editing of  BAP1 functionally classifies somatic and germline variants. Nature Genetics volume 56, pages1434–1445 (2024) 

**Clinvar:** Melissa J Landrum et al.ClinVar: public archive of relationships among sequence variation and human phenotype. Nucleic Acids Res. 2014. 42(Database issue): D980-985.

**AlphaFold:** Mihaly Varadi et al. AlphaFold Protein Structure Database in 2024: providing structure coverage for over 214 million protein sequences. Nucleic Acids Res. 2024 Jan 5;52(D1):D368-D375. 

**neXtProt:** Lydie Lane et al. neXtProt: a knowledge platform for human proteins. Nucleic Acids Res. 2012 Jan;40(Database issue):D76-83. 







