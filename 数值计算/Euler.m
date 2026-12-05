function Euler
syms x y
f=@(x,y)y-2*x/y;
y0=1;
x=0:0.00005:1;
for i=1:length(x)
    y1=y0+0.00005*f(x(i),y0);
    y0=y1;
    disp(y0);
end
disp('½á¹ûÎª');
disp(y0);
end