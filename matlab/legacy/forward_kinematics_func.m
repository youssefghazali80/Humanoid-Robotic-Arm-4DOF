
function X = forward_kinematics_func()

syms q1 q2 q3 q4

q=[q1;q2;q3;q4];

T01=simplify(transformation_func1( q1 , -0.0759 , 0 , -sym(pi/2) ));

T12=simplify(transformation_func1( q2-sym(pi/2) , 0 , 0 , sym(pi/2) ));

T23=simplify(transformation_func1( q3-sym(pi/2) , -0.14056 , 0 , sym(pi/2)));

T34=simplify(transformation_func1( q4-sym(pi/2) , 0.01278 , 0.1511 , 0 ));



T04=T01*T12*T23*T34;

X=[T04(1,4);
   T04(2,4);
   T04(3,4)];
disp("X=");
disp(eval(subs(X,q,[0;0;0;0])));
end
