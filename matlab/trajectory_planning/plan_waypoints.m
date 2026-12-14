function [q,info] = plan_waypoints(q0,positions)
%PLAN_WAYPOINTS Numeric IK at user-supplied Nx3 Cartesian waypoints.
% Stops on failure; does not produce hardware-ready or collision-free paths.
validateattributes(positions,{'numeric'},{'real','finite','2d','ncols',3,'nonempty'});
q = nan(size(positions,1),4);
info = repmat(struct('residual_m',NaN,'converged',false,'iterations',0),size(positions,1),1);
seed = q0(:);
for i=1:size(positions,1)
    [candidate,info(i)] = arm_ik(seed,positions(i,:));
    if ~info(i).converged, return; end
    q(i,:) = candidate.';
    seed = candidate;
end
end
