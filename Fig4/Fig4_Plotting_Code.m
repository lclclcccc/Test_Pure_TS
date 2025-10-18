%% ################ Load data ###########
clear all;clc;
R4_Data = load('.\Fig4_All_Data.mat');
color_list = R4_Data.color_list;
Rossler_epsilon2_list = R4_Data.Rossler_epsilon2_list;
Rossler_R2_list = R4_Data.Rossler_R2_list;
Rossler_R3_list = R4_Data.Rossler_R3_list;
FHN_epsilon2_list = R4_Data.FHN_epsilon2_list;
FHN_R2_list = R4_Data.FHN_R2_list;
FHN_R3_list = R4_Data.FHN_R3_list;
%% ################ Figure4 (a): Rossler ########### 
figure(4)
subplot(1,2,1,'position',[0.07,0.24,0.4,0.5])
    hold on;
    for kk = 1:3
       plot(Rossler_epsilon2_list,Rossler_R2_list(kk,:),'-','Linewidth',12,'Color',color_list(kk,:));
    end    
    plot(Rossler_epsilon2_list,Rossler_R3_list,'-','Linewidth',12,'Color',color_list(4,:));   
    hold off;
    box on
    xlim([Rossler_epsilon2_list(1) Rossler_epsilon2_list(end)])
    ylim([0,1])
    set(gca,'XTick',0:0.04:0.12,'XTickLabel',{'0','0.04','0.08','0.12'},...
            'YTick',0:0.2:1,'YTickLabel',{'0','','','','','1'},...
            'Linewidth',12,'FontName','Times New Roman','FontSize',62,'FontWeight','Bold');

    text(0.85,0.93,"(a)",'Units','normalized',"FontSize",80,'FontWeight','bold','FontName','Times New Roman')
    text(0.5,-0.18,"\epsilon",'Units','normalized',"FontSize",120,'FontWeight','bold','FontName','Times New Roman')
    text(-0.12,-0.08,"R^{(2)}, R^{(3)} of Rossler",'Units','normalized','Rotation',90,"FontSize",68,'FontWeight','bold','FontName','Times New Roman')
    legend({'R_{12}^{(2)}','R_{13}^{(2)}','R_{23}^{(2)}','R_{123}^{(3)}'},'NumColumns',2,...
            'LineWidth',12,'FontSize',56,'FontName','Times New Roman','FontWeight','bold',...
            'Position',[0.304,0.254,0.158,0.217]);
%% ################ Figure4 (b): FHN ########### 
subplot(1,2,2,'position',[0.57,0.24,0.4,0.5])
    hold on;
    for kk = 1:3
       plot(FHN_epsilon2_list,FHN_R2_list(kk,:),'-','Linewidth',12,'Color',color_list(kk,:));
    end        
    plot(FHN_epsilon2_list,FHN_R3_list,'-','Linewidth',12,'Color',color_list(4,:));
    hold off;
    box on
    xlim([FHN_epsilon2_list(1) FHN_epsilon2_list(end)])
    ylim([0,1])
    set(gca,'XTick',0:0.02:0.08,'XTickLabel',{'0','0.02','0.04','0.06','0.08'},...
            'YTick',0:0.2:1,'YTickLabel',{'0','','','','','1'},...
            'Linewidth',12,'FontName','Times New Roman','FontSize',62,'FontWeight','Bold');

    text(0.85,0.93,"(b)",'Units','normalized',"FontSize",80,'FontWeight','bold','FontName','Times New Roman');
    text(0.5,-0.18,"\epsilon",'Units','normalized',"FontSize",120,'FontWeight','bold','FontName','Times New Roman');
    text(-0.12,-0.01,"R^{(2)}, R^{(3)} of FHN",'Units','normalized','Rotation',90,"FontSize",68,'FontWeight','bold','FontName','Times New Roman')
    box on;