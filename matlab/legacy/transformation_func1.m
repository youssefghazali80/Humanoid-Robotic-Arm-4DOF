function T = transformation_func1(theta , d , a , alpha)
a11= cos(theta);
a12= -sin(theta)* cos(alpha);
a13= sin(theta)* sin(alpha);
a21= sin(theta);
a22= cos(theta) * cos(alpha);
a23= -cos(theta) * sin(alpha);
a31= 0;
a32= sin(alpha);
a33= cos(alpha);
x= a * cos(theta);
y= a * sin(theta);
z= d;


T = [a11 a12 a13 x;
    a21 a22 a23 y ;
    a31 a32 a33 z ;
     0   0   0  1 ] ;

end