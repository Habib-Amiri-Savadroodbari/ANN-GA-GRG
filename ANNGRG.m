close all;clear;clc;
% total responses
B=[0.4805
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
B=(B-mean(B)).^2;
B=sum(B);
% input train data
input_train=[0.1000	0.1000	0.1000	0.1000
0.1000	0.9000	0.1000	0.1000
0.1000	0.1000	0.9000	0.1000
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
0.9000	0.1000	0.1000	0.9000
0.9000	0.9000	0.1000	0.9000
0.9000	0.9000	0.9000	0.9000];
% input train data responses
target_train=[0.4805
0.7861
0.3426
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
0.1729
0.4047
0.1169];
% Convert row to column for input train
input_train=input_train';
% Convert row to column for target train
target_train=target_train';
% Normalize network data between -1 and +1
[pn,minp,maxp,tn,mint,maxt]=premnmx(input_train,target_train);
% training rate
f1.trainf1ram.lr=0.1;
% structure of the network
f1=newff(minmax(pn),[7,1],{'tansig','purelin'},'trainlm');
% First bias values
f1.b{1}=[-1.4714
   -1.9933
    1.0879
    1.0175
   -1.0491
   -2.0792
    2.3018];
% Second bias value
f1.b{2}=[-0.7101];
% The values of the final weights of the input layer neuron connections
f1.iw{1,1}=[1.1865   -2.2771   -1.4726   -0.5283
    1.2614   -1.2037    0.3210    0.9650
   -1.1103   -1.8173    1.1906    0.1833
   -0.6299    0.1134    2.6259   -1.2789
   -0.4261    2.3661    0.4408    2.3993
   -1.5224    0.9039   -1.5215    0.7022
    0.8563    0.1382    1.3089   -2.0595];
% The values of the final weights of the hidden layer neuron connections
f1.lw{2,1}=[-0.2657   -0.0953    0.1554   -0.7739   -0.1815    0.5108    0.9389];
% Giving input and getting output
y1=sim(f1,pn);
% Denormlization of network output
output_train=postmnmx(y1,mint,maxt);
% view(f1);
% input test data
input_test=[0.1000	0.9000	0.9000	0.1000
0.9000	0.1000	0.9000	0.5000
0.9000	0.5000	0.1000	0.9000];
% input test data responses
target_test=[0.2897
0.1386
0.1307];
% Convert row to column for input test
input_test=input_test';
% Convert row to column for target test
target_test=target_test';
p2=tramnmx(input_test,minp,maxp);
% Giving input and getting output
y2=sim(f1,p2);
output_test=postmnmx(y2,mint,maxt);
%% Evaluating traing performance
A=(output_train-target_train).^2;
MSEtrain=sum(A)/21;     % Calculate MSE for train  
R2train=1-sum(A)/B;     % Calculate R2 for train    
GFtrain=R2train+1/exp(MSEtrain);    % Calculate GF for train
%% Evaluating testing performance
A=(output_test-target_test).^2;
MSEtest=sum(A)/3;    % Calculate MSE for test
R2test=1-sum(A)/B;   % Calculate R2 for test
GFtest=R2test+1/exp(MSEtest);% Calculate GF for test
%% total goodness function
Gtotal=21*GFtrain/24+3*GFtest/24
A1=output_train; %  Network output training data(prediction)
B1=target_train; % The actual values of the training data
A2=output_test; %  Network output testing data(prediction)
B2=target_test; % The actual values of the testing data
save f1