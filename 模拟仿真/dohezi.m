function solhe=dohezi(x) 
global N m ke r0 

if(isempty(N)||isempty(m)||isempty(ke)||isempty(r0)) %全局变量未初始化时采用默认参数，保证可单独调用
 N=2; m=ones(1,N); ke=[1 1]; r0=1;
end
solhe=zeros(4*N,1); %x(4*j-3),x(4*j-2),x(4*j-1),x(4*j)分别为第j个粒子的vx,x,vy,y；solhe(4*j-3),solhe(4*j-2),solhe(4*j-1),solhe(4*j)分别对应vx,x,vy,y四个值对时间t的导数；
 
for j=1:N %j对应每个粒子??
 solhe(4*j-3)=0;solhe(4*j-1)=0; 
 for k=1:N
if j~=k %第j个粒子受到除了第j个粒子之外的其他所有粒子的作用力，所以要把其他粒子施加的作用全部求和。这里的作用力又分为两种：强相互作用的力和电磁相互作用的力。?
 
 r=((x(4*j-2)-x(4*k-2))^2+(x(4*j)-x(4*k))^2)^0.5; %r为第j个粒子和第k个粒子的相对距离???????????
 solhe(4*j-3)=solhe(4*j-3)+15/m(j)/r^2*(1/r0-1/r)*exp(-r/r0)*(x(4*k-2)-x(4*j-2))+ke(j)*ke(k)/m(j)/137*(x(4*j-2)-x(4*k-2))/r^3; 
 
solhe(4*j-1)=solhe(4*j-1)+15/m(j)/r^2*(1/r0-1/r)*exp(-r/r0)*(x(4*k)-x(4*j))+ke(j)*ke(k)/m(j)/137*(x(4*j)-x(4*k))/r^3; 
else 
end 
 end 
 
solhe(4*j-2)=x(4*j-3); 
 solhe(4*j)=x(4*j-1); 
end 