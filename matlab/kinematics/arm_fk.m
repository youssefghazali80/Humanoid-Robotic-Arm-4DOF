function [position, transform] = arm_fk(q)
%ARM_FK End-effector position (m) and homogeneous transform for q (rad).
T = arm_transforms(q);
transform = T(:,:,end);
position = transform(1:3,4);
end
