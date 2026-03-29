function root = SecantMethod(x0,x1,step,epes) %1 2 5 0.001

n=1;
er=1; %Maximum error value

if f(x0)*f(x1) < 0

    while(n <= step && er>epes)
        
        f_x0 = f(x0);
        
        f_x1 = f(x1);
       
        if (f_x1 - f_x0 == 0)
            error('Division by zero encountered in secant method');
        end

        x2 = x1 - (f_x1*(x1-x0))/(f_x1 - f_x0);

        er = abs((x2-x1)/x1);

        x0=x1;
        x1=x2;
        n=n+1;
        error(n)=er;
        stp(n)=n;

    end

    root=x2;
    plot(stp,error);
    xlabel('Stp');
    ylabel('Error');
else
    warning(['No root guaranteed in the given interval f(x0) and f(x1) have the same sign']);
end
