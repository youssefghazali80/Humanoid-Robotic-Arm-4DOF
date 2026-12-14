function Jdot = arm_jacobian_dot(q, qdot)
%ARM_JACOBIAN_DOT Directional derivative along qdot; numerical central difference.
validateattributes(q, {'numeric'}, {'real','finite','numel',4});
validateattributes(qdot, {'numeric'}, {'real','finite','numel',4});
q = q(:); qdot = qdot(:);
% Scale the time perturbation to keep the angular perturbation small.
h = 1e-5/max(1,norm(qdot,inf));
Jdot = (arm_jacobian(q+h*qdot)-arm_jacobian(q-h*qdot))/(2*h);
end
