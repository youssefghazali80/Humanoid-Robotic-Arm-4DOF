function [qdot,residual] = arm_inverse_velocity(q,twist)
%ARM_INVERSE_VELOCITY Least-squares inverse; a 4-DOF arm cannot realize every 6D twist.
validateattributes(twist, {'numeric'}, {'real','finite','numel',6});
J = arm_jacobian(q);
qdot = pinv(J)*twist(:);
residual = J*qdot-twist(:);
end
