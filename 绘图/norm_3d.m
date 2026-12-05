x=-pi:0.1:pi;
y=-pi:0.1:pi;
[a,b]=meshgrid(x,y);
z=(1/sqrt(2*pi))*exp(-(a.^2+b.^2)/2);
surf(a,b,z)