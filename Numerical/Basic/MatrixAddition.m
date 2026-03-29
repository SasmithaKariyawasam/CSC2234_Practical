a=[1 2 3;4 5 6];
b=[7 8 9;10 11 12];

[m,n]= size(a);
[m1,n1] = size(b);

if m~=m1 || n~=n1
    error('Dimention Not Match!');
end

c=zeros(m,n);

for i=1:m %for row
    for j=1:n %for column
        c(i,j)= a(i,j)+b(i,j);
    end
end

disp("Addition of the matrix a and b: ");
disp(c);


      