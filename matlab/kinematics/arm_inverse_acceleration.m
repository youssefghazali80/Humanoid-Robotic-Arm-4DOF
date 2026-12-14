function [qddot,residual] = arm_inverse_acceleration(q,qdot,acceleration)
%ARM_INVERSE_ACCELERATION Least-squares inverse of the geometric twist derivative.
validateattributes(qdot, {'numeric'}, {'real','finite','numel',4});
validateattributes(acceleration, {'numeric'}, {'real','finite','numel',6});
J = arm_jacobian(q);
bias = arm_jacobian_dot(q,qdot)*qdot(:);
qddot = pinv(J)*(acceleration(:)-bias);
residual = J*qddot+bias-acceleration(:);
end
