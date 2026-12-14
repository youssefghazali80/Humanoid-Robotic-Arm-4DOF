
function  J_inv = inverse_jacobian_matrix(q)

X = forward_kinematics_func();

J =jacobian(X,q);

J_inv=pinv(J);
end
