function twist = arm_velocity(q, qdot)
%ARM_VELOCITY [linear m/s; angular rad/s] in the base frame.
validateattributes(qdot, {'numeric'}, {'real','finite','numel',4});
twist = arm_jacobian(q)*qdot(:);
end
