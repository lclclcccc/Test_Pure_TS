%% ################ Load data ###########
clear all;clc;
Sup_R5_Data = load('.\Appendix_fig5_All_Data.mat');
Color_lines = Sup_R5_Data.Color_lines;
Color_background = Sup_R5_Data.Color_background;
pos_ind = Sup_R5_Data.pos_ind;
FaceAlpha = Sup_R5_Data.FaceAlpha;
%% ################ Supplementaryy Meterial Figure5(a): data of system with 4 oscillators ########### 
N4_choose_2 = Sup_R5_Data.N4_choose_2;
N4_choose_3 = Sup_R5_Data.N4_choose_3;
N4_choose_4 = Sup_R5_Data.N4_choose_4;

N4_R2_list = Sup_R5_Data.N4_R2_list;
N4_R3_list = Sup_R5_Data.N4_R3_list; 
N4_R4_list = Sup_R5_Data.N4_R4_list;
N4_LEs_list = Sup_R5_Data.N4_LEs_list;
N4_delta_list = Sup_R5_Data.N4_delta_list;
%% ################ Supplementaryy Meterial Figure5(a): order parameters of system with 4 oscillators ########### 
figure(5);
    h1 = subplot(4,1,1,'Position',pos_ind(1,:));
    hold on
    for kk = 1:size(N4_choose_2,1)
        h11(kk) = plot(N4_delta_list,N4_R2_list(kk,:),'LineWidth',6,'Color',Color_lines(3,:));
    end 
    for kk = 1:size(N4_choose_3,1)
        h22(kk) = plot(N4_delta_list,N4_R3_list(kk,:),'LineWidth',6,'Color',Color_lines(2,:));
    end    
    h14 = plot(N4_delta_list,N4_R4_list,'LineWidth',6,'Color',Color_lines(4,:));   
    xlim([0.12,0.3]); 
    ylim([0,1.02]);
    set(gca,'XTick',0.12:0.06:0.3,'xticklabel',{},'YTick',[0.5,1],'YTickLabel',{'0.5','1'},...
            'FontSize',32,'FontName','Times New Roman','Linewidth',6,'FontWeight','Bold');
    box on; 
    %% ################ Supplementaryy Meterial Figure5(a) green shaded region ########### 
    TimeStep = N4_delta_list(2) - N4_delta_list(1);
    XlabRang = get(gca,'xlim');
    XlabMin = XlabRang(1);
    XlabMmax = XlabRang(2);
    YlabRang = get(gca,'ylim');
    YlabMmin = YlabRang(1);
    YlabMmax = YlabRang(2);
    
    Part4 = fill(0.12+[147*TimeStep 147*TimeStep 152*TimeStep 152*TimeStep],[YlabMmin YlabMmax YlabMmax YlabMmin],...
                'r','FaceColor',Color_background(1,:),'EdgeColor',Color_background(1,:),'FaceAlpha',FaceAlpha,'LineWidth',1);
    set(gca,'child',[h14 h11 Part4 h22])
    legend([h11(1) h22(1) h14],'R^{(2)}','R^{(3)}','R^{(4)}','position',...
           [0.093,0.773669946154432,0.149081926829274,0.046898637119111],...
           'NumColumns',3)
    text(-0.12,0.94,"(a)",'Units','normalized','FontSize',60,'FontName','Times New Roman','FontWeight','Bold');
    text(-0.05,0.03,'R^{(2)}, R^{(3)}, R^{(4)}','Units','normalized','Rotation',90,'FontSize',32,...
                    'FontName','Times New Roman','FontWeight','Bold'); 
    hold off;
    %% ################ Supplementaryy Meterial Figure5(a): Lyapunov exponents of system with 4 oscillators ########### 
    h2 = subplot(4,1,2,'Position',pos_ind(2,:));
    hold on
    h31 = plot(N4_delta_list,N4_LEs_list(1,:),'Linewidth',6,'Color',[0.98,0.80,0.10]);
    h32 = plot(N4_delta_list,N4_LEs_list(2,:),'Linewidth',6,'Color',Color_lines(2,:));
    h33 = plot(N4_delta_list,N4_LEs_list(3,:),'Linewidth',6,'Color',Color_lines(3,:));
    h35 = plot(N4_delta_list,N4_LEs_list(4,:),'Linewidth',6,'Color',Color_lines(4,:));
    h34 = plot(N4_delta_list,zeros(1,length(N4_delta_list)),'-','Linewidth',4,'Color','k');     
    box on;
    xlim([0.12,0.3]); 
    ylim([-0.14,0.008]);
    set(gca,'XTick',0.12:0.06:0.3,'xticklabel',{'0.12','0.18','0.24','0.3'},'YTick',[-0.1,0],'YTickLabel',{'-0.1','0'},...
            'FontSize',32,'FontName','Times New Roman','Linewidth',6,'FontWeight','Bold');
    %% ################ Supplementaryy Meterial Figure5(a) green shaded region ########### 
    TimeStep = N4_delta_list(2) - N4_delta_list(1);
    XlabRang = get(gca,'xlim');
    XlabMin = XlabRang(1);
    XlabMmax = XlabRang(2);
    YlabRang = get(gca,'ylim');
    YlabMmin = YlabRang(1);
    YlabMmax = YlabRang(2);

    Part41 = fill(0.12+[147*TimeStep 147*TimeStep 152*TimeStep 152*TimeStep],[YlabMmin YlabMmax YlabMmax YlabMmin],...
                    'r','FaceColor',Color_background(1,:),'EdgeColor',Color_background(1,:),'FaceAlpha',FaceAlpha,'LineWidth',1);
    set(gca,'child',[Part41, h34,h31,h32,h33,h35]);
    text(0.5,-0.135,'\delta','Units','normalized','FontSize',40,'FontName','Times New Roman','FontWeight','Bold'); 
    text(-0.05,0.42,'LEs','Units','normalized','Rotation',90,'FontSize',34,'FontName','Times New Roman','FontWeight','Bold');  
    hold off;
%% ################ Supplementaryy Meterial Figure5(b): data of system with 5 oscillators ########### 
N5_choose_2 = Sup_R5_Data.N5_choose_2;
N5_choose_3 = Sup_R5_Data.N5_choose_3;
N5_choose_4 = Sup_R5_Data.N5_choose_4;
N5_choose_5 = Sup_R5_Data.N5_choose_5;

N5_R2_list = Sup_R5_Data.N5_R2_list;
N5_R3_list = Sup_R5_Data.N5_R3_list;
N5_R4_list = Sup_R5_Data.N5_R4_list;
N5_R5_list = Sup_R5_Data.N5_R5_list; 
N5_LEs_list = Sup_R5_Data.N5_LEs_list;
N5_delta_list = Sup_R5_Data.N5_delta_list;
%% ################ Supplementaryy Meterial Figure5(b): order parameters of system with 5 oscillators ########### 
h3 = subplot(4,1,3,'Position',pos_ind(3,:));
    hold on
    for kk = 1:size(N5_choose_2,1)
        h21(kk) = plot(N5_delta_list,N5_R2_list(kk,:),'LineWidth',6,'Color',Color_lines(3,:));           
    end
    for kk = 1:size(N5_choose_3,1)
        h22(kk) = plot(N5_delta_list,N5_R3_list(kk,:),'LineWidth',6,'Color',Color_lines(2,:));           
    end
    for kk = 1:size(N5_choose_4,1)
        h23(kk) = plot(N5_delta_list,N5_R4_list(kk,:),'LineWidth',6,'Color',Color_lines(1,:));           
    end    
    h24 = plot(N5_delta_list,N5_R5_list,'LineWidth',6,'Color',Color_lines(4,:));
    xlim([0 0.08]);
    ylim([0,1.02]);
    set(gca,'XTick',0:0.02:0.08,'xticklabel',[],'YTick',[0.5,1],'YTickLabel',{'0.5','1'},...
            'FontSize',36,'FontName','Times New Roman','Linewidth',6,'FontWeight','Bold');
    box on;
 %% ################ Supplementaryy Meterial Figure5(b) green shaded region ###########
    TimeStep = N5_delta_list(2) - N5_delta_list(1);
    XlabRang = get(gca,'xlim');
    XlabMin = XlabRang(1);
    XlabMmax = XlabRang(2);
    YlabRang = get(gca,'ylim');
    YlabMmin = YlabRang(1);
    YlabMmax = YlabRang(2);

    Part2 = fill(0+[25*TimeStep 25*TimeStep 27*TimeStep 27*TimeStep],[YlabMmin YlabMmax YlabMmax YlabMmin],...
                    'r','FaceColor',Color_background(1,:),'EdgeColor',Color_background(1,:),'FaceAlpha',FaceAlpha,'LineWidth',1);

    set(gca,'child',[h24 h21 Part2 h23 h22]);
    legend([h21(1) h22(1) h23(1) h24],'R^{(2)}','R^{(3)}','R^{(4)}','R^{(5)}',...
           'position',[0.1,0.284858801669384,0.193749996600673,0.049924355637107],...
           'NumColumns',4)
    text(-0.12,1.05,"(b)",'Units','normalized','FontSize',60,'FontName','Times New Roman','FontWeight','Bold');
    text(-0.05,-0.03,'R^{(2)}, R^{(3)}, R^{(4)}, R^{(5)}','Units','normalized','Rotation',90,'FontSize',30.6,'FontName','Times New Roman','FontWeight','Bold'); 
%% ################ Supplementaryy Meterial Figure5(b): Lyapunov exponents of system with 5 oscillators ########### 
    h4 = subplot(4,1,4,'Position',pos_ind(4,:));
    hold on   
    h41 = plot(N5_delta_list,N5_LEs_list(3,:),'Linewidth',6,'Color',[0.98,0.80,0.10]);%Color_lines(1,:)
    h42 = plot(N5_delta_list,N5_LEs_list(2,:),'Linewidth',6,'Color',Color_lines(2,:));
    h43 = plot(N5_delta_list,N5_LEs_list(1,:),'Linewidth',6,'Color',Color_lines(3,:));
    h44 = plot(N5_delta_list,N5_LEs_list(4,:),'Linewidth',6,'Color',Color_lines(5,:));
    h45 = plot(N5_delta_list,N5_LEs_list(5,:),'Linewidth',6,'Color',Color_lines(4,:));
    h46 = plot(N5_delta_list,zeros(1,length(N5_delta_list)),'-','Linewidth',4,'Color','k');      
    set(gca,'XTick',0:0.02:0.08,'xticklabel',{'0','0.02','0.04','0.06','0.08'},...
            'YTick',[-0.08,0],'YTickLabel',{'-0.08','0'},...
            'FontSize',36,'FontName','Times New Roman','Linewidth',6,'FontWeight','Bold');
    box on;
    xlim([0,0.08]);
    ylim([-0.102,0.005]);
 %% ################ Supplementaryy Meterial Figure5(b) green shaded region ###########
    TimeStep = N5_delta_list(2) - N5_delta_list(1);
    XlabRang = get(gca,'xlim');
    XlabMin = XlabRang(1);
    XlabMmax = XlabRang(2);
    YlabRang = get(gca,'ylim');
    YlabMmin = YlabRang(1);
    YlabMmax = YlabRang(2);
    Part22 = fill(0+[25*TimeStep 25*TimeStep 27*TimeStep 27*TimeStep],[YlabMmin YlabMmax YlabMmax YlabMmin],...
                    'r','FaceColor',Color_background(1,:),'EdgeColor',Color_background(1,:),'FaceAlpha',FaceAlpha,'LineWidth',1);

    set(gca,'child',[h46 h41 h42 h43 h44 h45 Part22]);
    text(0.5,-0.25,'\delta','Units','normalized','FontSize',40,'FontName','Times New Roman','FontWeight','Bold'); 
    text(-0.05,0.4,'LEs','Units','normalized','Rotation',90,'FontSize',34,'FontName','Times New Roman','FontWeight','Bold'); 
    hold off;