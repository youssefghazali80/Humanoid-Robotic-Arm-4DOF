function q = inverse_kinematics_func(q0, X)
syms q1 q2 q3 q4
qs=[q1;q2;q3;q4];
%J_inv = inverse_jacobian_matrix(qs);

Xs = forward_kinematics_func();
J=jacobian(Xs,qs);
qc=q0;
qn=[0;0;0;0];

Xc =eval(subs(Xs,qs,qc));

e=(Xc-X);
 while abs(e(1,1)) >= 0.0001 || abs(e(2,1)) >= 0.0001 || abs(e(3,1)) >= 0.0001
       Jc=eval(subs(J,[q1;q2;q3;q4],qc));
       Jc_inv=pinv(Jc);
       qn=(qc-Jc_inv*e);
       qc=qn;
       disp('qc=');
       disp(qc);
       Xc = eval(subs(Xs,qs,qc));
       disp('Xc=');
       disp(Xc);
       e=(Xc-X);
       disp('e=');
       disp(e);
 end
 q=single(wrapTo2Pi(qn));
 disp(q*180/pi);
end

