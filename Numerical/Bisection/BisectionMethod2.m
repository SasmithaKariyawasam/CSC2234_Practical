function root = BisectionMethod2(xl,xu,step,epes) %1 2 5 0.001

%xl,xu are boundries

% F(1)=-1, F(2)=4
% (-2)*(4)<0 condition True
% 1st iter
% While(1<=5 && 1>0.001)
% Condition True
% Xm_old=0
% Xm=(1+2)/2 = 2.5
% 1 1.5 2


n=1;
er=1; %Maximum error value
xm=0; %

iter = [];
xm_values = [];
error = [];


if f(xl)*f(xu) < 0

    while(n <= step && er > epes)
        %1<=5 && 1>0.001

        xm_old = xm;
        xm = (xl+xu)/2;

        if f(xl)*f(xm) < 0
    
        xu = xm;
        else
        xl = xm;
        end
    
        if n>1
            er = abs((xm - xm_old)/xm);
        end

        iter(n) = n;
        xm_values(n) = xm;
        errors(n) = er;

        n = n+1;
    end

    root = xm;

    figure
    plot(iter,xm_values)
    xlabel('Iteration')
    ylabel('Root Approximation')
    grid on

else
    disp('This is no root in this interval');
end

end