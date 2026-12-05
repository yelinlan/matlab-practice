dt=0.001;
v=10;
x=[0 0 0 10 10 10 10 0 0 0];
hold on
d=10;

while (d>0.1)
    for i=1:2:7
   d=sqrt((x(i)-x(i+2))^2+(x(i+1)-x(i+3))^2) ;
   x(i)=x(i)+v*dt*(x(i+2)-x(i))/d;
    x(i+1)=x(i+1)+v*dt*(x(i+3)-x(i+1))/d;
    plot(x(i),x(i+1),'.');
    end
    x(9)=x(1)-1;
    x(10)=x(2);
   % drawnow
end
