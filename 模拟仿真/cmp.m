function  y=cmp(x)
i=1;
y=zeros(1,200);
while(i<200)
if (mod(x,2)==0)
        x=x/2;
        y(i)=x;
        i=i+1;
else
        x=3*x+1;
        y(i)=x;
        i=i+1;
end
    
if(x>0 && x==floor(x) && bitand(x,x-1)==0) %x 为正整数且是 2 的幂（& 是逻辑与，按位与要用 bitand）
    plot(y(1:i-1),'-s');

end
end
end
