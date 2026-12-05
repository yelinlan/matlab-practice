%this is afunction to draw a 3D picture
x=-10:0.1:10;
y=-10:0.1:10;
[X Y]=meshgrid(x,y);
f=sin(sqrt(X.*X+Y.*Y))./(sqrt(X.*X+Y.*Y));
mesh(x,y,f);