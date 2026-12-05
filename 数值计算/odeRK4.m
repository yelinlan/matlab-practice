function odeRK4(a,b,y0,n)
	h=(b-a)/n;
    x=a:h:b;
    y=y0*ones(1,n+1);
	for i=1:n
		K1=f(x(i),y(i));
		K2=f(x(i)+h/2,y(i)+h*K1/2);
		K3=f(x(i)+h/2,y(i)+h*K2/2);
		K4=f(x(i)+h,y(i)+h*K3);
		y(i+1)=y(i)+h*(K1+2*K2+2*K3+K4)/6;
end 
    for k=1:n+1
		fprintf('x[%d]=%f\ty[%d]=%f\n',k-1,x(k),k-1,y(k));
    end
	