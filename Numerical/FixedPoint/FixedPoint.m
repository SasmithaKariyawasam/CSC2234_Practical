function Answer = FixedPoint(x0,steps,epes)

xr=x0;
n=1;
er=1;

while(n<=steps && er>epes)
    xr_old =xr; %1.5
    xr=g(xr_old);
    if xr ~= 0
        er=abs((xr-xr_old)/xr);
    end
    n=n+1;
    error(n)=er;
    stp(n)=n;
end
plot(stp,error);
xlabel('str');
ylabel('error');
Answer=xr;
end