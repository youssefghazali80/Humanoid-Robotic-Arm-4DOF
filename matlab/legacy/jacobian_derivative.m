function J_dot = jacobian_derivative(q, q_dot)
syms q1 q2 q3 q4 q1d q2d q3d q4d
J = jacobian_matrix(q);
J_dot= diff(J,q1)*q1d+diff(J,q2)*q2d+diff(J,q3)*q3d+diff(J,q4)*q4d;
end