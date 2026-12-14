function Task_Space3 = task_traj3(Xf2,Xf3,Tf3,Ts)
c13=(Xf3(1,1)-Xf2(1,1))/Tf3;
c23=Xf3(2,1)-0.025*sin(8*(pi));
c33=Xf3(3,1)-0.025*cos(8*(pi));
i3=1;
k3=1;
r=1;
qc3=[5.84;6.2;0.93;1.92];
for t3=0:Ts:Tf3
      X=c13*t3+Xf2(1,1);
      Y=c23+0.025*sin((2*(pi)/3)*(t3));
      Z=c33+0.025*cos((2*(pi)/3)*(t3));
      XV3(k3,1)=X;
      YV3(k3,1)=Y;
      ZV3(k3,1)=Z;
      Task_Space3(i3,1)=X;
      Task_Space3(i3+1,1)=Y;
      Task_Space3(i3+2,1)=Z;
      q=inverse_kinematics_func(qc3,Task_Space3(i3:i3+2));  
      qc3=q;
      qd=q*180/pi;
      while r<=4
          if qd(r,1)>=270
              qd(r,1)=qd(r,1)-360;
          end
          r=r+1;
      end
      r=1;
      Array_q3(1:4,k3)=round(qd,2);
      i3=i3+3;
      k3=k3+1;
      assignin('base','qf',q);
end
assignin('base','c',Array_q3);
assignin('base','x3',XV3);
assignin('base','y3',YV3);
assignin('base','z3',ZV3);
figure name 'Trajectory 3'
plot3(XV3,YV3,ZV3,'-');

xlabel('X-axis');
ylabel('Y-axis');
zlabel('Z-axis');
figure name ' Full Trajectory'
plot3([x1;x2;x3],[y1;y2;y3],[z1;z2;z3],'-');
xlabel('X-axis');
ylabel('Y-axis');
zlabel('Z-axis');
end