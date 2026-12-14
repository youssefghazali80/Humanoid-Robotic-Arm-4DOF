function J = arm_jacobian(q)
%ARM_JACOBIAN Geometric 6x4 Jacobian in the base frame.
T = arm_transforms(q);
p = T(1:3,4,end);
J = zeros(6,4);
for k = 1:4
    axis = T(1:3,3,k);
    origin = T(1:3,4,k);
    J(:,k) = [cross(axis,p-origin); axis];
end
end
