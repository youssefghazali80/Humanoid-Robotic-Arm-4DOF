function T = arm_transforms(q)
%ARM_TRANSFORMS Cumulative standard DH transforms; radians and meters.
% T(:,:,1) is the base frame, T(:,:,5) is the end-effector frame.
validateattributes(q, {'numeric'}, {'real','finite','numel',4});
q = q(:);
d = [-0.0759, 0, -0.14056, 0.01278];
a = [0, 0, 0, 0.1511];
alpha = [-pi/2, pi/2, pi/2, 0];
offset = [0; -pi/2; -pi/2; -pi/2];
T = repmat(eye(4),1,1,5);
for k = 1:4
    theta = q(k) + offset(k);
    ct = cos(theta); st = sin(theta);
    ca = cos(alpha(k)); sa = sin(alpha(k));
    A = [ct, -st*ca, st*sa, a(k)*ct;
         st, ct*ca, -ct*sa, a(k)*st;
         0, sa, ca, d(k);
         0, 0, 0, 1];
    T(:,:,k+1) = T(:,:,k)*A;
end
end
