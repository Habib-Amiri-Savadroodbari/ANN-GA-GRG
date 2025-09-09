% 	Fitness Function for Genetic Algorithm
function G=fitnessfunc(R)
    load f1;
    % GRG
    p1=tramnmx(R',minp1,maxp1);
    y1=sim(f1,p1);
    y1=postmnmx(y1,mint1,maxt1);
    % Cost Function
    G=sqrt((y1-0.99)^2);
end