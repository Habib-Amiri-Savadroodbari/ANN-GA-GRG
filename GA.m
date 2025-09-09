%% ANN-GA Code to Optimization
clear
close all
clc
%% Developing Objective Functions
% Input
input_train=[0.1000	0.1000	0.1000	0.1000
0.1000	0.9000	0.1000	0.1000
0.1000	0.1000	0.9000	0.1000
0.1000	0.9000	0.9000	0.1000
0.1000	0.5000	0.5000	0.5000
0.1000	0.1000	0.1000	0.9000
0.1000	0.9000	0.1000	0.9000
0.1000	0.1000	0.9000	0.9000
0.1000	0.9000	0.9000	0.9000
0.5000	0.5000	0.9000	0.1000
0.5000	0.9000	0.1000	0.5000
0.5000	0.5000	0.5000	0.5000
0.5000	0.9000	0.5000	0.5000
0.5000	0.1000	0.5000	0.9000
0.5000	0.5000	0.5000	0.9000
0.9000	0.9000	0.5000	0.1000
0.9000	0.1000	0.9000	0.1000
0.9000	0.9000	0.9000	0.1000
0.9000	0.5000	0.5000	0.5000
0.9000	0.1000	0.9000	0.5000
0.9000	0.1000	0.1000	0.9000
0.9000	0.5000	0.1000	0.9000
0.9000	0.9000	0.1000	0.9000
0.9000	0.9000	0.9000	0.9000];
target_train=[0.4805
0.7861
0.3426
0.2897
0.4053
0.3855
0.4013
0.1000
0.2041
0.3526
0.9000
0.3866
0.2085
0.2480
0.3260
0.2416
0.1356
0.2364
0.3891
0.1386
0.1729
0.1307
0.4047
0.1169];
input_train=input_train';
%% GRG
target_train1=target_train(:,1)';
[pn1,minp1,maxp1,tn1,mint1,maxt1]=premnmx(input_train,target_train1);
f1.trainparam.lr=0.1;
f1=newff(minmax(pn1),[7,1],{'tansig','purelin'},'trainlm');
f1.b{1}=[-1.4714
   -1.9933
    1.0879
    1.0175
   -1.0491
   -2.0792
    2.3018];
% csvwrite('ExportedData1.csv',f1.iw{1,1})   % to save weight as excel file
% Second bias value
f1.b{2}=[-0.7101];
% The values ??of the final weights of the input layer neuron connections
f1.iw{1,1}=[1.1865   -2.2771   -1.4726   -0.5283
    1.2614   -1.2037    0.3210    0.9650
   -1.1103   -1.8173    1.1906    0.1833
   -0.6299    0.1134    2.6259   -1.2789
   -0.4261    2.3661    0.4408    2.3993
   -1.5224    0.9039   -1.5215    0.7022
    0.8563    0.1382    1.3089   -2.0595];
% The values of the final weights of the hidden layer neuron connections
f1.lw{2,1}=[-0.2657   -0.0953    0.1554   -0.7739   -0.1815    0.5108    0.9389];
    save f1;
    disp 'Objective Function are Saved'   
%% Start with the default options
options = optimoptions('ga');
%% Modify options setting
PS=50;
MI=ceil(0.1*PS);
options = optimoptions(options,'PopulationSize', PS);
options = optimoptions(options,'MaxGenerations', 40);
options = optimoptions(options,'CreationFcn', @gacreationuniform);
options = optimoptions(options,'FitnessScalingFcn', @fitscalingrank);
options = optimoptions(options,'SelectionFcn', @selectionroulette);
options = optimoptions(options,'EliteCount', 1);
options = optimoptions(options,'MutationFcn', {  @mutationadaptfeasible 0.2});
options = optimoptions(options,'CrossoverFcn', @crossovertwopoint);
options = optimoptions(options,'CrossoverFraction', 0.8);
options = optimoptions(options,'FitnessLimit', 0);
options = optimoptions(options,'Display', 'off');
options = optimoptions(options,'PlotFcn', {  @gaplotbestf @gaplotrange });
[x,fval,exitflag,output,population,score] = ...
ga(@fitnessfunc,4,[],[],[],[],[0.1,0.1,0.1,0.1],[0.9,0.9,0.9,0.9],[],[],options);
% fix(x)
x
fval