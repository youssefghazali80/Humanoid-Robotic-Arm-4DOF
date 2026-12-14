function Task_Space1 = task_trajectory1(X0,Xf1,Tf1,Ts)
% c11=(Xf1(1,1)-X0(1,1))/Tf1;
% c21=(Xf1(2,1)-X0(2,1))/Tf1;
% c31=(Xf1(3,1)-X0(3,1))/Tf1;
  

   c11=Xf1(1,1)-.996*cos(pi/4);
   %c21=Xf1(2,1)+.24*sin(pi/4);
   c31=(Xf1(3,1)-X0(3,1))/Tf1;
 
i1=1;
k1=1;
r=1;
qc1=[.8;.1;1.5;1.5];
for t1=0:Ts:Tf1
      % X=c11*t1+X0(1,1);
      % Y=c21*t1+X0(2,1);
      % Z=c31*t1+X0(3,1);
     
      
      
       X=c11+.996*cos((pi/20)*t1);
       Y=-0.1697*sin((pi/20)*t1);
       Z=c31*t1+X0(3,1);
      
       
       
       XV1(k1,1)=X;
      YV1(k1,1)=Y;
      ZV1(k1,1)=Z;
      Task_Space1(i1,1)=X;
      Task_Space1(i1+1,1)=Y;
      Task_Space1(i1+2,1)=Z;
      q=inverse_kinematics_func(qc1,Task_Space1(i1:i1+2));  
      qc1=q;
      qd=q*180/pi;
      while r<=4
          if qd(r,1)>=270
              qd(r,1)=qd(r,1)-360;
          end
          r=r+1;
      end
      r=1;
      Array_q1(1:4,k1)=round(qd,2);
      i1=i1+3;
      k1=k1+1;
      assignin('base','qf',q);
end
%Array_q1(1:4,1)=[0;0;0;0];
assignin('base','a',Array_q1);
assignin('base','x1',XV1);
assignin('base','y1',YV1);
assignin('base','z1',ZV1);
figure name 'Trajectory 1'
plot3(XV1,YV1,ZV1,'-');
xlabel('X-axis');
ylabel('Y-axis');
zlabel('Z-axis');
end