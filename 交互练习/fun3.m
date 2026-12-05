% a,b,c,x1,x2,delt,realpart,imagepart
a=input('请输入a:');
b=input('请输入b:');
c=input('请输入c:');
delt=b^2-4*a*c;
if(delt>0)
    fprintf('该方程有两个不同的实根。\n');
    x1=(-b+sqrt(delt))/(2*a);
    x2=(-b-sqrt(delt))/(2*a);
    fprintf('x1=%f\tx2=%f',x1,x2);
elseif(delt==0)
    fprintf('该方程有两个相同的实根。\n');
    x1=-b/(2*a);
    fprintf('x1=x2=%f',x1);
else
    fprintf('该方程有两个不同的复数根。\n');
    realpart=-b/(2*a);
    imagepart=sqrt(abs(delt))/(2*a);
    fprintf('x1=%f+%fi\tx2=%f-%fi\n',realpart,imagepart,realpart,imagepart);
end
    
    