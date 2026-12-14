function Task_Space2 = task_traj2(Xf1, Xf2, Tf2, Ts)
c12=(Xf2(1,1)-Xf1(1,1))/Tf2;
c22=(Xf2(2,1)-Xf1(2,1))/Tf2;
c32=(Xf2(3,1)-Xf1(3,1))/Tf2;
i2=1;
k2=1;
r=1;
qc2=[5.7;6.11;0.87;1.95];
for t2=0:Ts:Tf2
      X=c12*t2+Xf1(1,1);
      Y=c22*t2+Xf1(2,1);
      Z=c32*t2+Xf1(3,1);
      XV2(k2,1)=X;
      YV2(k2,1)=Y;
      ZV2(k2,1)=Z;
      Task_Space2(i2,1)=X;
      Task_Space2(i2+1,1)=Y;
      Task_Space2(i2+2,1)=Z;
      q=inverse_kinematics_func(qc2,Task_Space2(i2:i2+2));  
      qc2=q;
      qd=q*180/pi;
      while r<=4
          if qd(r,1)>=270
              qd(r,1)=qd(r,1)-360;
          end
          r=r+1;
      end
      r=1;
      Array_q2(1:4,k2)=round(qd,2);
      i2=i2+3;
      k2=k2+1;
      assignin('base','qf',q);
end
assignin('base','b',Array_q2);
assignin('base','x2',XV2);
assignin('base','y2',YV2);
assignin('base','z2',ZV2);
figure name 'Trajectory 2'
plot3(XV2,YV2,ZV2,'-');
xlabel('X-axis');
ylabel('Y-axis');
zlabel('Z-axis');
end