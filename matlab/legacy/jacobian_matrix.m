function J = jacobian_matrix(q)

syms q1 q2 q3 q4

T01=simplify(transformation_func1( q1 , -0.0759 , 0 , -sym(pi/2) ));

T12=simplify(transformation_func1( q2-sym(pi/2) , 0 , 0 , sym(pi/2) ));

T23=simplify(transformation_func1( q3-sym(pi/2) , -0.14056 , 0 , sym(pi/2)));

T34=simplify(transformation_func1( q4-sym(pi/2) , 0.01278 , 0.1511 , 0 ));
T02=T01*T12;
T03=T02*T23;
T04=T03*T34;

Jw1=[0;0;1];
Jw2=T01(1:3,3);
Jw3=T02(1:3,3);
Jw4=T03(1:3,3);

O00=[0;0;0];
O01=T01(1:3,4);
O02=T02(1:3,4);
O03=T03(1:3,4);
O04=T04(1:3,4);

Jv1=cross(Jw1,(O04-O00));
Jv2=cross(Jw2,(O04-O01));
Jv3=cross(Jw3,(O04-O02));
Jv4=cross(Jw4,(O04-O03));

J=[Jv1 Jv2 Jv3 Jv4;
   Jw1 Jw2 Jw3 Jw4];


end