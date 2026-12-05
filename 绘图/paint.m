%绘制各种图形

subplot(2,2,1);
theta=-4*pi:0.01:4*pi;
a=1;
x1=a*(theta-sin(theta));
y1=a*(1-cos(theta));
plot(x1,y1);
subplot(2,2,2);
x2=a*power(cos(theta),3);
y2=a*power(sin(theta),3);
plot(x2,y2);
    subplot(2,2,3);
    theta=0:0.01:4*pi;
x3=a*(cos(theta)+theta.*sin(theta));
y3=a*(sin(theta)-theta.*cos(theta));
plot(x3,y3);
