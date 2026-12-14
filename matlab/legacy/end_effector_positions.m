function [X, Y, Z]=end_effector_positions(q1, q2, q3, q4)

syms q1 q2 q3 q4

T01=transformation_func1( q1 , -0.080 , 0 , -90 );
T12=transformation_func1( q2-90 , 0 , 0 , 90 );
T23=transformation_func1( q3-90 , -0.142 , 0 , 90);
T34=transformation_func1( q4-90 , 0 , 0.166 , 0 );


T04=T01*T12*T23*T34;

X = T04(1,4);
Y = T04(2,4);
Z = T04(3,4);



end