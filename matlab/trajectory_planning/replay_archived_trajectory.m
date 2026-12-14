function result = replay_archived_trajectory()
%REPLAY_ARCHIVED_TRAJECTORY Replay the saved MATLAB plan without physical motion.
root = fileparts(fileparts(fileparts(mfilename('fullpath'))));
addpath(fullfile(root,'matlab','kinematics'));
data = readtable(fullfile(root,'data','original_trajectory.csv'));
q = deg2rad(data{:,{'q1_deg','q2_deg','q3_deg','q4_deg'}});
target = data{:,{'x_m','y_m','z_m'}};
actual = zeros(size(target));
for k = 1:size(q,1), actual(k,:) = arm_fk(q(k,:)).'; end
error_m = vecnorm(actual-target,2,2);
result = table(data.segment,data.time_s,error_m,'VariableNames',{'segment','time_s','error_m'});
fprintf('Archived plan: %d samples; RMS %.3f mm; max %.3f mm\n',height(data),1e3*sqrt(mean(error_m.^2)),1e3*max(error_m));
figure('Name','Archived reference vs FK');
plot3(target(:,1),target(:,2),target(:,3),'-','LineWidth',2); hold on;
plot3(actual(:,1),actual(:,2),actual(:,3),'--','LineWidth',1.2);
axis equal; grid on; xlabel('X (m)'); ylabel('Y (m)'); zlabel('Z (m)');
legend('Archived Cartesian plan','FK of archived joint angles','Location','best');
end
