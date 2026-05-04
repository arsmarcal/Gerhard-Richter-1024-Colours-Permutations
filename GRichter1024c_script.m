% SCRIPT to run function GRichter1024c 
% Created by Andre Marcal in May 2026 in support to the paper: 
% 'Some interesting permutations of Gerhard Richter's 1024 Colours'
% Andre R. S. Marcal, Univ. Porto, Portugal (andre.marcal@fc.up.pt) 
% The Mathematical Intelligencer (under review, May 2026)

FNAme='Lampo.png';   % Base image filename (standard format) 
NE=32;  % No of elements (16 to 32)
SZ=1;   % Output images size (1- 640x640; 2- 960x960; 3- 1280x1280)
CD=5;   % Colour distance (1 to 7, more details below)
SP=3;   % Sampling points per block ( SP x SP , e.g. 3x3 points)
HM=0;   % Histogram Matching ( 0- No ; 1- Polynomial ; 2- Uniform )
VID=0;  % Create video with permutations ( 0- No ; 1- Yes )
FIG=1;  % Show figure with 1024-permutation ( 0-No ; 1-Yes )

IM=GRichter1024c(FNAme,NE,SZ,CD,SP,HM,VID,FIG);

% The output (IM) is the 1024-permutation image
% IM=GRichter1024c('Lampo.png',32,1,5,3,0,0,1);

% Colour Models / Distances:
% 1 --- RGB Euclidean
% 2 --- RGB City Block 
% 3 --- HSV Adjusted City Block
% 4 --- L*a*b* City Block
% 5 --- L*a*b* Hybrid
% 6 --- L*a*b* Euclidean
% 7 --- Normalised CIEDE2000 (factor 150)
