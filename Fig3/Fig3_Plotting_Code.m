%% ################ Load data ###########
clear all;clc;
R3_Data = load('.\Fig3_All_Data.mat');
Color_list = R3_Data.Color_list;
sigma_list = R3_Data.sigma_list;
sigma_ratio_PT_list = R3_Data.sigma_ratio_PT_list;
sigma_Count_pairwise_list = R3_Data.sigma_Count_pairwise_list;
sigma_Count_triplet_list = R3_Data.sigma_Count_triplet_list;
%% ################ Figure3 (a) ########### 
figure(3);
subplot(1,2,1,'position',[0.052390625,0.5,0.396,0.478]);  
    yyaxis right;
        p1 = plot(sigma_list,sigma_ratio_PT_list,'-','Linewidth',12,'Color',Color_list(3,:));  
        ylim([-0.006,1])
        set(gca,'Ytick',[0,0.5,1],'YTickLabel',{'0','','1'},'ycolor',Color_list(3,:),'Linewidth',10);

    yyaxis left
        hold on
        p2 = plot(sigma_list,sigma_Count_pairwise_list,'-','Linewidth',12,'Color',Color_list(1,:)); % PS
        p3 = plot(sigma_list,sigma_Count_triplet_list,'-','Linewidth',12,'Color',Color_list(2,:)); % TS 
        hold off;
        xlim([sigma_list(1) sigma_list(end)]);
        ylim([0.1,1500])
        set(gca,'xscale','log','yscale','log','ycolor',Color_list(1,:),...
                'Linewidth',10,'FontName','Times New Roman','FontSize',54,'FontWeight','Bold',...
                'XTick',[0.01,0.1,1,10],'Xticklabel',{'10^{-2}','10^{-1}','10^{0}','10^{1}'},...
                'YTick',[0.1,1,10,100,1000],'Yticklabel',{'10^{-1}','','','','10^{3}'});  

    text(-0.09,0.3,'Count','Units','normalized','Rotation',90,'FontSize',80,'FontName','Times New Roman','FontWeight','Bold','Color',Color_list(1,:)); 
    text(0.5,-0.12,'\sigma','Units','normalized','FontSize',120,'FontName','Times New Roman','FontWeight','Bold');
    text(0.02,0.92,1,'(a)','Units','normalized','FontSize',90,'FontName','Times New Roman','FontWeight','Bold');   
    text(1.05,0.21,'Ratio (r)','Units','normalized','Rotation',90,'FontSize',80,'FontName','Times New Roman','FontWeight','Bold','Color',Color_list(3,:));
    box on  
    leg = legend([p2 p3 p1],'Count (pairwise)','Count (triplet)','Ratio (pure triplet)');
    set(leg,'FontSize',40,'Linewidth',4,'FontWeight','Bold','position',[0.055546878965397,0.550604085988183,0.190234369924292,0.139939481570032]);
%% ################ Figure3 (b) ########### 
epsilon2_list = R3_Data.epsilon2_list;
epsilon2_ratio_PT_list = R3_Data.epsilon2_ratio_PT_list;
epsilon2_Count_pairwise_list = R3_Data.epsilon2_Count_pairwise_list;
epsilon2_Count_triplet_list = R3_Data.epsilon2_Count_triplet_list;

subplot(1,2,2,'position',[0.556,0.5,0.396,0.478]) 
        yyaxis right;
            p4 = plot(epsilon2_list,epsilon2_ratio_PT_list,'-','Linewidth',12,'Color',Color_list(3,:));      
            xlim([epsilon2_list(1) epsilon2_list(end)]);
            ylim([-0.006,1])
            box on
            set(gca,'Ytick',[0,0.5,1],'YTickLabel',{'0','','1'},'ycolor',Color_list(3,:),'Linewidth',6,'FontName','Times New Roman','FontSize',35,'FontWeight','Bold');

        yyaxis left;
            hold on
            p5 = plot(epsilon2_list,epsilon2_Count_pairwise_list,'-','Linewidth',12,'Color',Color_list(1,:));%PS
            p6 = plot(epsilon2_list,epsilon2_Count_triplet_list,'-','Linewidth',12,'Color',Color_list(2,:));%TS        
            hold off;box on;
            ylim([1,1500]);
            set(gca,'xscale','log','yscale','log','ycolor',Color_list(1,:),'Linewidth',10,...
                    'FontName','Times New Roman','FontSize',54,'FontWeight','Bold',...
                    'XTick',[0.001,0.01,0.1],'Xticklabel',{'10^{-3}','10^{-2}','10^{-1}'},...
                    'YTick',[1,10,100,1000],'Yticklabel',{'10^{0}','','','10^{3}'});  

        text(-0.09,0.3,'Count','Units','normalized','Rotation',90,'FontSize',80,'FontName','Times New Roman','FontWeight','Bold','Color',Color_list(1,:));
        text(0.5,-0.12,'\epsilon','Units','normalized','FontSize',120,'FontName','Times New Roman','FontWeight','Bold');
        text(1.05,0.21,'Ratio (r)','Units','normalized','Rotation',90,'FontSize',80,'FontName','Times New Roman','FontWeight','Bold','Color',Color_list(3,:));
        text(0.02,0.88,"(b)",'Units','normalized','FontSize',90,'FontName','Times New Roman','FontWeight','Bold');


