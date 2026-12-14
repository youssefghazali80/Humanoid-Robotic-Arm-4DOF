function acceleration = arm_acceleration(q,qdot,qddot)
%ARM_ACCELERATION Time derivative of the geometric twist.
validateattributes(qdot, {'numeric'}, {'real','finite','numel',4});
validateattributes(qddot, {'numeric'}, {'real','finite','numel',4});
acceleration = arm_jacobian_dot(q,qdot)*qdot(:)+arm_jacobian(q)*qddot(:);
end
