%% ################ Load data ###########
clear all;clc;
Sup_R2_Data = load('.\Appendix_fig2_All_Data.mat');
Color_list = Sup_R2_Data.Color_list;
Pos_list = Sup_R2_Data.Pos_list;
tag_list = Sup_R2_Data.tag_list;
ylabel_list = Sup_R2_Data.ylabel_list;
fig_ylim = Sup_R2_Data.fig_ylim;
fig_ytick = Sup_R2_Data.fig_ytick;
theta_list = Sup_R2_Data.theta_list;
dtheta_dt_list = Sup_R2_Data.dtheta_dt_list;
%% ################ Supplementaryy Meterial Figure2(a)-(c) : phases of oscillators ########### 
figure(2)
for kk = 1:3
    s1 = subplot('position',Pos_list(kk,:));
    plot(theta_list(:,kk),'LineWidth',12,'Color',Color_list(kk,:));
    xlim([247500,size(theta_list,1)]);
    ylim([fig_ylim(kk,1),fig_ylim(kk,2)]);
    text(0.5,-0.16,0,"t",'Units','normalized','FontSize',48,'FontName','Times New Roman','FontWeight','Bold')
    text(-0.21,0.5,0,ylabel_list{kk},'Units','normalized','Rotation',90,'FontSize',48,'FontName','Times New Roman','FontWeight','Bold')
    text(0.03,0.935,0,tag_list{kk},'Units','normalized','FontSize',65,'FontName','Times New Roman','FontWeight','Bold')
    box on;
    set(s1,'xscale','log','yscale','log','FontName','Times New Roman',...
           'FontSize',36,'FontWeight','Bold','Linewidth',6,...
           'YTick',fig_ytick(kk,:),'YTickLabel',...
           arrayfun(@(x) num2str(x),round(fig_ytick(kk,:)),'UniformOutput',false));
end
%% ################ Supplementaryy Meterial Figure2(d) : instantaneous frequencies of oscillators########### 
s2 = subplot('position',[0.548,0.3,0.44,0.4]);
    plot(dtheta_dt_list,'Linewidth',12);
    xlim([247500,size(theta_list,1)])
    ylim([0,1.35]);
    text(0.5,-0.16,0,"t",'Units','normalized','FontSize',48,'FontName','Times New Roman','FontWeight','Bold')
    text(-0.05,0.5,0,'$\dot{\theta}$','Interpreter','latex','Units','normalized','Rotation',90,....
        'FontSize',48,'FontName','Times New Roman','FontWeight','Bold')
    box on;
    text(0.008,0.935,0,"(d)",'Units','normalized','FontSize',65,'FontName','Times New Roman','FontWeight','Bold')
    leg = legend('$$\bf{\dot{\theta_1}}$$',"$$\bf{\dot{\theta_2}}$$","$$\bf{\dot{\theta_3}}$$");
    set(leg,'Interpreter','latex','Position',[0.87578125,0.63464447806354,0.106679305286464,0.051355768606216],'NumColumns',3);
    set(s2, 'xscale','log','FontName','Times New Roman','FontSize',36,'FontWeight','Bold','Linewidth',6,...
            'YTick',0:0.5:1,'YTickLabel',{'0','0.5','1'})

