%关于函数图像绘制的相关说明

subplot(2,2,1);%将绘制窗口分成2x2的块，当前取为第一块
theta=-4*pi:0.01:4*pi;%对自变量进行处理
a=1;
x1=a*(theta-sin(theta));
y1=a*(1-cos(theta));
plot(x1,y1);

