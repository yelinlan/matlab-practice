m=-2pi:0.05:pi;
n=-pi:0.025:pi/2;
[a,b]=meshgrid(m,n);
x=cos(a).*cos(b);
y=cos(a).*sin(b);
z=sin(a);
surf(x,y,z)
