function DJSP_tianchongyanse = Gantt_chart(S_data)%%%%%%%%%%%%%y轴填充颜色
%%%%%%%%%%%%%%%%%初始调度甘特图%%%%%%%%%%%%%%%%%%%
figure(1)
d=3;%已调度工件的上边界
D=6;%已调度工件下边界
X=[];
Y=[];
for k=1:6 %X轴剩余5个工件
    K=(k-1)*6;%%%%%%%%%%%工序的个数
    JJ=K+1;
    Ss1='J';
    Ss2=num2str(S_data(JJ,1));
    Ss=strcat(Ss1,Ss2);
    for i=1:5%工序的个数
        m=i+K;
        X=[S_data(m,7),S_data(m,8),S_data(m,8),S_data(m,7),S_data(m,7)];
        Y=[-d,-d,-D,-D,-d];%每个工件的距离
        plot(X,Y,'LineWidth',1)
        grid on;
        hold on
        %%%%%%%%%%%%填充颜色
        g=S_data(m,5);
        tianchongyanse=yanse61(S_data,m,g,d,D);
        x1=(S_data(m,7)+S_data(m,8))/2-2;
        y1=-(D+d)/2;
        s3=num2str(S_data(m,3));
        s4='-M';
        s5=num2str(S_data(m,5));
        s=strcat(s3,s4,s5);
        text(x1,y1,s);
    end
    text(-3,y1,Ss);
    grid on;
    hold on
    d=5+d;
    D=d+3;
end
m1=[-0.05 -0.05];
m2=[-1 -31];
plot(m1,m2,'k');
new_cmax=max(S_data(:,8));
m1=[new_cmax new_cmax];
m2=[-1.1 -33];
plot(m1,m2,'r');
ss1=num2str(new_cmax);
ss2='Cmax=';
s=strcat(ss2,ss1);
te=text(new_cmax-3,-33.5,s);
set(te,'Color','r');
