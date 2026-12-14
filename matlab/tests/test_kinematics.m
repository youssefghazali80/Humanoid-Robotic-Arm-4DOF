function tests = test_kinematics
tests = functiontests(localfunctions);
end
function setupOnce(testCase)
root = fileparts(fileparts(fileparts(mfilename('fullpath'))));
addpath(fullfile(root,'matlab','kinematics'));
testCase.TestData.root = root;
end
function testZeroPose(testCase)
verifyEqual(testCase,arm_fk(zeros(4,1)),[.29166;0;-.08868],'AbsTol',1e-10);
end
function testJacobianFiniteDifference(testCase)
q = [.3;-.2;.9;.7]; h = 1e-6; J = arm_jacobian(q);
numerical = zeros(3,4);
for i=1:4
    dq = zeros(4,1); dq(i) = h;
    numerical(:,i) = (arm_fk(q+dq)-arm_fk(q-dq))/(2*h);
end
verifyEqual(testCase,J(1:3,:),numerical,'AbsTol',1e-9);
end
function testIKRoundTrip(testCase)
q = [.2;-.25;.9;.7];
goal = arm_fk(q);
[solution,info] = arm_ik(q+[.08;-.06;.04;-.05],goal);
verifyTrue(testCase,info.converged);
verifyLessThanOrEqual(testCase,norm(arm_fk(solution)-goal),1e-4);
end
function testIKAlreadySolved(testCase)
q = [.2;-.25;.9;.7];
[answer,info] = arm_ik(q,arm_fk(q));
verifyEqual(testCase,answer,q,'AbsTol',1e-12);
verifyEqual(testCase,info.iterations,0);
end
function testIKUnreachable(testCase)
[~,info] = arm_ik(zeros(4,1),[10;10;10],1e-4,10);
verifyFalse(testCase,info.converged);
verifyLessThanOrEqual(testCase,info.iterations,10);
end
function testArchivedSamples(testCase)
data = readtable(fullfile(testCase.TestData.root,'data','original_trajectory.csv'));
q = deg2rad(data{:,{'q1_deg','q2_deg','q3_deg','q4_deg'}});
target = data{:,{'x_m','y_m','z_m'}};
for i=1:size(q,1)
    verifyLessThan(testCase,norm(arm_fk(q(i,:))-target(i,:).'),2e-4);
end
end
