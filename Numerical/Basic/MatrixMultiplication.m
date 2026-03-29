a=[1 2 3;4 5 6];
b=[7 8;9 10;11 12];

[m1,n1]= size(a);
[m2,n2]= size(b);

if n1~=m2
    disp("Dimention do not match!");
end

c=zeros(m1,n2);

for i=1:m1
    for j=1:n2
        for k=1:n1
            c(i,j)= c(i,j)+a(i,k)*b(k,j);
        end
    end
end

disp("Matrix Multiplication:");
disp(c);

