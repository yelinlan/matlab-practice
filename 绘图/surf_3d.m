x=1:10;
y=1:10;
[X Y]=meshgrid(x,y);
z=exp(-0.5*(X.^2+Y.^2));
%z=zeros(10,10);
%for ii=1:10
  %  for jj=1:10
  %      z(ii,jj)=exp(-0.5*(x(ii)^2+y(jj)^2));
  %  end
%end

%
mesh(x,y,z);