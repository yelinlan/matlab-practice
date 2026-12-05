%绘制隐函数曲面 x^2+y^2+z^2=1（单位球面）
%fimplicit3 需 MATLAB R2016b 及以上版本
fimplicit3(@(x,y,z) x.^2+y.^2+z.^2-1)
