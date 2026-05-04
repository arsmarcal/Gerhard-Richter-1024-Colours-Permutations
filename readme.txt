********************************************************************
MATLAB code to create synthetic image with a permutation of Gerhard Richter's 1024 Colours that matches a base image.
********************************************************************
Created by Andre Marcal in May 2026 in support to the paper:
   Some interesting permutations of Gerhard Richter's 1024 Colours
   The Mathematical Intelligencer (under review, May 2026)
   Andre R. S. Marcal, Univ. Porto, Portugal (andre.marcal@fc.up.pt)
********************************************************************

The following files are provided:
* GRichter1024c.p
* GRichter1024c_script.m
* Ref_1024Farben.mat
* Ref1_1024Farben.jpg
* Lampo.png

The main function (GRichter1024c.p) can be called by the command window in MATLAB, following the instructions below, or via the script (GRichter1024c_script.m). The 1024 colour information is provided in Ref_1024Farben.mat, and Ref1_1024Farben.jpg is a synthetic version of the original painting (1024 Colours) by Gerhard Richter. The file Lampo.png is an example of a base image.

********************************************************************

e.g. of use (from MATLAB Command Window):

IM=GRichter1024c('Lampo.png',32,1,5,3,0,0,1);
IM=GRichter1024c('Lampo.png',30,1,3,3,1,1,0);


Details about the 8 input parameters:

IM=GRichter1024c(FNAme,NE,SZ,CD,SP,HM,VID,FIG);

FNAme -- Base image filename (standard format)
NE ----- No of elements (16 to 32)
SZ ----- Output images size (1- 640x640; 2- 960x960; 3- 1280x1280)
CD ----- Colour distance (1 to 7, more details below)
SP ----- Sampling points per block ( SP x SP , e.g. 3x3 points)
HM ----- Histogram Matching ( 0- No ; 1- Polynomial ; 2- Uniform )
VID ---- Create video with permutations ( 0- No ; 1- Yes )
FIG ---- Show figure with 1024-permutation ( 0-No ; 1-Yes )

********************************************************************
Colour Models / Distances:
1 --- RGB Euclidean
2 --- RGB City Block 
3 --- HSV Adjusted City Bloc4 --- L*a*b* City Block
5 --- L*a*b* Hybrid
6 --- L*a*b* Euclidean
7 --- Normalised CIEDE2000 (factor 150)
********************************************************************