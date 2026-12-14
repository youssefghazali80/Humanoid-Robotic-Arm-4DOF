function [q,info] = arm_ik(q0,target,tolerance,maxIterations)
%ARM_IK Damped least-squares position IK with finite iteration budget.
% No joint limits or collision checking: simulation only.
% A failed solve returns the best iterate and info.converged == false.
if nargin < 3, tolerance = 1e-4; end
if nargin < 4, maxIterations = 100; end
validateattributes(q0, {'numeric'}, {'real','finite','numel',4});
validateattributes(target, {'numeric'}, {'real','finite','numel',3});
validateattributes(tolerance, {'numeric'}, {'scalar','real','finite','positive'});
validateattributes(maxIterations, {'numeric'}, {'scalar','real','finite','integer','nonnegative'});
q = q0(:);
target = target(:);
lambda = 1e-3;
iterations = 0;
for k = 1:maxIterations
    errorVector = target-arm_fk(q);
    if norm(errorVector) <= tolerance, break; end
    J = arm_jacobian(q);
    Jp = J(1:3,:);
    delta = Jp'*((Jp*Jp'+lambda^2*eye(3))\errorVector);
    % Limit angular step and accept only a decrease in residual.
    delta = delta*min(1,0.25/max(norm(delta,inf),eps));
    accepted = false;
    for backtrack = 0:10
        trial = q+delta*(0.5^backtrack);
        if norm(target-arm_fk(trial)) < norm(errorVector)
            q = trial;
            accepted = true;
            break
        end
    end
    iterations = k;
    if ~accepted, break; end
end
info.residual_m = norm(target-arm_fk(q));
info.converged = info.residual_m <= tolerance;
info.iterations = iterations;
end
