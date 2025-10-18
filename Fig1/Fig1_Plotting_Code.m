%% ################ Load data ###########
clear all; clc;
R_Data = load(".\Fig1_All_Data.mat");
Color_list = R_Data.Color_list ;
Color_background = R_Data.Color_background;
State_Color = R_Data.State_Color;
Color_lines = R_Data.Color_lines;
Tag_list = R_Data.Tag_list;
Tag_list_2 = R_Data.Tag_list_2;
%% ################ Figure1 (a) - (e) : phase differences ########### 
delta_list_R = R_Data.delta_list_R;
set(gcf,'position',[250 300 1200 1100])
figure(1)
for delta_ind = 1:5
    subplot('position',[0.0346+(delta_ind-1)*0.201725,0.816,0.15,0.18]);
    hold on;
    f1 = nan(1,4);
    for kk = 1:4
        abs_delta_Phi = delta_list_R{delta_ind}(:,kk);             
        f1(kk) = plot(abs_delta_Phi,'Linewidth',12,'Color',Color_list(kk,:));           
    end   
    set(gca,'xscale','log','yscale','log','FontName','Times New Roman',...
            'FontSize',32,'FontWeight','Bold','Linewidth',4);
    if delta_ind == 5
        xlim([0 4e6]);
        xticks([10 1000000]);
        xticklabels({"10^{1}","10^{6}"});
    else
        xlim([0 4e5]);
        xticks([10 100000]);
        xticklabels({"10^{1}","10^{5}"});
    end
     
   if (delta_ind == 1)
        ylim([0,200]);
        yticks([1 100]);
        yticklabels({"10^{0}","10^{2}"});        
        hold off;
    elseif (delta_ind == 3)
        ylim([0,40000]);
        yticks([0.1 10000]);
        yticklabels({"10^{-1}","10^{4}"});
        hold off;
    elseif (delta_ind == 5)
        ylim([0,50000000]);
        yticks([0.001 1000000]);
        yticklabels({"10^{-3}","10^{6}"});
        hold off;
    elseif (delta_ind == 4)
        ylim([0 6000]);
        yticks([0.001 1000]);
        yticklabels({"10^{-3}","10^{3}"});
        hold off;
    else
        set(gca,'child',[f1(1) f1(2) f1(3) f1(4)]); 
        ylim([0 2000]);
        yticks([10 1000]);
        yticklabels({"10^{1}","10^{3}"});
        hold off;
   end
   text(0.5,-0.18,'t','Units','normalized','FontName','Times New Roman','Fontsize',40,'FontWeight','Bold');
        
    box on;
    if delta_ind == 5
        text(0.5,-0.18,'t','Units','normalized','FontName','Times New Roman','Fontsize',40,'FontWeight','Bold');
    end
   text(0.78,0.92,num2str(Tag_list{delta_ind}),'Units','normalized','FontSize',32,'FontWeight','Bold','FontName','Times New Roman');  
   text(-0.1317,0.3,'|\Delta\phi|','Units','normalized','Rotation',90,'FontName','Times New Roman','Fontsize',32,'FontWeight','Bold');
end
leg = legend('|\Delta\phi_{12}^{(2)}|','|\Delta\phi_{13}^{(2)}|','|\Delta\phi_{23}^{(2)}|','|\Delta\phi_{123}^{(3)}|');
set(leg,'position',[0.842075001082663,0.90896868505229,0.112499997834675,0.086611192679081],'FontSize',22,'NumColumns',2);

%% ################ Figure1 (f) - (j) : The poincare map of the system ########### 
Map_list = R_Data.Map_list;
ax_2 = nan(1,5);
for delta_ind = 1:5  
    if delta_ind <= 2
        markersize = 42;
    elseif delta_ind <=4
        markersize = 30;
    else
        markersize = 18;
    end
    theta_2 = Map_list{delta_ind}(:,1);
    theta_3 = Map_list{delta_ind}(:,2);
    ax_2(delta_ind) = subplot('position',[0.0346+(delta_ind-1)*0.201725+0.015,0.575,0.12,0.18]);%'position',[0.075+(delta_ind-1)*0.19,0.58,0.12,0.18]
    H = plot(theta_2,theta_3);
    set(H,'linestyle','none','marker','.','linewidth',2,'markerSize',markersize,'Color',[0.30,0.75,0.93]);
    set(gca,'xlim',[0,2*pi],'xtick',[0 2*pi]);
    set(gca,'ylim',[0,2*pi],'ytick',[0 2*pi]);
    set(gca,'XTickLabel',{'0','2\pi'})
    set(gca,'YTickLabel',{'0','2\pi'})
    set(gca,'Linewidth',4,'FontName','Times New Roman','FontSize',32,'FontWeight','Bold') 
    box on;
    if (delta_ind == 3) || (delta_ind == 2)
        text(0.78,0.92,num2str(Tag_list_2{delta_ind}),'Units','normalized','FontSize',35,'FontWeight','Bold','FontName','Times New Roman');
    elseif (delta_ind == 3)
        text(0.77,0.92,num2str(Tag_list_2{delta_ind}),'Units','normalized','FontSize',35,'FontWeight','Bold','FontName','Times New Roman');
    else        
        text(0.78,0.92,num2str(Tag_list_2{delta_ind}),'Units','normalized','FontSize',35,'FontWeight','Bold','FontName','Times New Roman');
    end
    text(0.45,-0.17,'\theta_2','Units','normalized','FontName','Times New Roman','FontSize',35,'FontWeight','Bold')   
    text(-0.1254,0.4094,'\theta_3','Units','normalized','Rotation',90,'FontName','Times New Roman','FontSize',35,'FontWeight','Bold');
end

%% ################ Figure1 (k) - (l) : Order Parameters and LEs under natural frequency based on equ(4) and (5) in main text ########### 
Line1_R2_list = R_Data.Line1_R2_list;
Line1_R3_list = R_Data.Line1_R3_list;
Line1_LEs_list = R_Data.Line1_LEs_list;
Line1_delta_list = R_Data.Line1_delta_list;
h1 = subplot('position',[0.06,0.273,0.4,0.218]);
    hold on
    h11 = plot(Line1_delta_list,Line1_R2_list(1,:),'LineWidth',12,'Color',Color_lines(1,:));
    h12 = plot(Line1_delta_list,Line1_R2_list(2,:),'LineWidth',12,'Color',Color_lines(2,:));
    h13 = plot(Line1_delta_list,Line1_R2_list(3,:),'LineWidth',12,'Color',Color_lines(3,:));    
    h14 = plot(Line1_delta_list,Line1_R3_list,'LineWidth',12,'Color',Color_lines(4,:)); 
    xlim([0 0.545]);
    ylim([0,1.01]);    
    set(gca,'xtick',[0,0.2,0.4],'xticklabel',{},'FontSize',32,'FontName','Times New Roman','Linewidth',4,'FontWeight','Bold');
    box on;    
    TimeStep = 0.01;
    XlabRang = get(gca,'xlim');
    XlabMin = XlabRang(1);
    XlabMmax = XlabRang(2);
    YlabRang = get(gca,'ylim');
    YlabMmin = YlabRang(1);
    YlabMmax = YlabRang(2);
    FaceAlpha = 0.4;
    Part1 = fill(0+[0 0 0.005 0.005],[YlabMmin YlabMmax YlabMmax YlabMmin],...
                'r','FaceColor',Color_background(1,:),'EdgeColor','none','FaceAlpha',FaceAlpha);
    Part2 = fill(0.005+[0 0 2*TimeStep 2*TimeStep],[YlabMmin YlabMmax YlabMmax YlabMmin],...
                 'r','FaceColor',Color_background(1,:),'EdgeColor','none','FaceAlpha',FaceAlpha);
    Part3 = fill(0.005+[2*TimeStep 2*TimeStep 20*TimeStep 20*TimeStep],[YlabMmin YlabMmax YlabMmax YlabMmin],...
                'r','FaceColor',Color_background(5,:),'EdgeColor','none','FaceAlpha',FaceAlpha);
    Part4 = fill(0.005+[20*TimeStep 20*TimeStep 35*TimeStep 35*TimeStep],[YlabMmin YlabMmax YlabMmax YlabMmin],...
                'r','FaceColor',Color_background(2,:),'EdgeColor','none','FaceAlpha',FaceAlpha);
    Part5 = fill(0.005+[35*TimeStep 35*TimeStep 36*TimeStep 36*TimeStep],[YlabMmin YlabMmax YlabMmax YlabMmin],...
                 'r','FaceColor',Color_background(5,:),'EdgeColor','none','FaceAlpha',FaceAlpha);
    Part6 = fill(0.005+[36*TimeStep 36*TimeStep 48*TimeStep 48*TimeStep],[YlabMmin YlabMmax YlabMmax YlabMmin],...
                 'r','FaceColor',Color_background(2,:),'EdgeColor','none','FaceAlpha',FaceAlpha);
    Part7 = fill(0.005+[48*TimeStep 48*TimeStep 54*TimeStep 54*TimeStep],[YlabMmin YlabMmax YlabMmax YlabMmin],...
                 'r','FaceColor',Color_background(4,:),'EdgeColor','none','FaceAlpha',FaceAlpha);
    set(gca,'child',[h11 h12 h13 h14 Part1 Part2 Part3 Part4 Part5 Part6 Part7])    
    text(0.92,0.92,"(k)",'Units','normalized','FontSize',35,'FontName','Times New Roman','FontWeight','Bold');
    text(-0.12,0.15,'R^{(2)}, R^{(3)}','Units','normalized','Rotation',90,'FontSize',35,'FontName','Times New Roman','FontWeight','Bold');     
    hold off;

    h3 = subplot('position',[0.06,0.049,0.4,0.218]);
    hold on
    h31 = plot(Line1_delta_list,Line1_LEs_list(1,:),'Linewidth',12,'Color',Color_lines(1,:));
    h32 = plot(Line1_delta_list,Line1_LEs_list(2,:),'Linewidth',12,'Color',Color_lines(2,:));
    h33 = plot(Line1_delta_list,Line1_LEs_list(3,:),'Linewidth',12,'Color',Color_lines(3,:));
    h34 = plot(Line1_delta_list,zeros(1,length(Line1_delta_list)),'-','Linewidth',3.5,'Color','k'); 
    box on;
    xlim([0 0.545]);
    ylim([-0.65 0.045]);
    set(gca,'xtick',[0,0.2,0.4],'xticklabel',{'0','0.2','0.4'},'FontSize',32,'FontName','Times New Roman','Linewidth',4,'FontWeight','Bold');
    TimeStep = 0.01;
    XlabRang = get(gca,'xlim');
    XlabMin = XlabRang(1);
    XlabMmax = XlabRang(2);
    YlabRang = get(gca,'ylim');
    YlabMmin = YlabRang(1);
    YlabMmax = YlabRang(2);
    FaceAlpha = 0.4;
    Part1 = fill(0+[0 0 0.005 0.005],[YlabMmin YlabMmax YlabMmax YlabMmin],...
                'r','FaceColor',Color_background(1,:),'EdgeColor','none','FaceAlpha',FaceAlpha);
    Part2 = fill(0.005+[0 0 2*TimeStep 2*TimeStep],[YlabMmin YlabMmax YlabMmax YlabMmin],...
                 'r','FaceColor',Color_background(1,:),'EdgeColor','none','FaceAlpha',FaceAlpha);
    Part3 = fill(0.005+[2*TimeStep 2*TimeStep 20*TimeStep 20*TimeStep],[YlabMmin YlabMmax YlabMmax YlabMmin],...
                'r','FaceColor',Color_background(5,:),'EdgeColor','none','FaceAlpha',FaceAlpha);
    Part4 = fill(0.005+[20*TimeStep 20*TimeStep 35*TimeStep 35*TimeStep],[YlabMmin YlabMmax YlabMmax YlabMmin],...
                'r','FaceColor',Color_background(2,:),'EdgeColor','none','FaceAlpha',FaceAlpha);
    Part5 = fill(0.005+[35*TimeStep 35*TimeStep 36*TimeStep 36*TimeStep],[YlabMmin YlabMmax YlabMmax YlabMmin],...
                 'r','FaceColor',Color_background(5,:),'EdgeColor','none','FaceAlpha',FaceAlpha);
    Part6 = fill(0.005+[36*TimeStep 36*TimeStep 48*TimeStep 48*TimeStep],[YlabMmin YlabMmax YlabMmax YlabMmin],...
                 'r','FaceColor',Color_background(2,:),'EdgeColor','none','FaceAlpha',FaceAlpha);
    Part7 = fill(0.005+[48*TimeStep 48*TimeStep 54*TimeStep 54*TimeStep],[YlabMmin YlabMmax YlabMmax YlabMmin],...
                 'r','FaceColor',Color_background(4,:),'EdgeColor','none','FaceAlpha',FaceAlpha);
    set(gca,'child',[h34 h31 h32 h33 Part1 Part2 Part3 Part4 Part5 Part6 Part7]);
    text(-0.12,0.3,'LEs','Units','normalized','Rotation',90,'FontSize',35,'FontName','Times New Roman','FontWeight','Bold'); 
    text(0.5,-0.15,'\delta','Units','normalized','FontSize',45,'FontName','Times New Roman','FontWeight','Bold');   
    text(0.93,0.8656,"(l)",'Units','normalized','FontSize',35,'FontName','Times New Roman','FontWeight','Bold');
    hold off;
%% ################ Figure1 (m) - (n) : Order Parameters and LEs under natural frequency based on equ(6) and (7) in main text ########### 
Line2_R2_list = R_Data.Line2_R2_list;
Line2_R3_list = R_Data.Line2_R3_list;
Line2_LEs_list = R_Data.Line2_LEs_list;
Line2_delta_list = R_Data.Line2_delta_list;
h2 = subplot('position',[0.57,0.273,0.4,0.218]);
    hold on
    h21 = plot(Line2_delta_list,Line2_R2_list(1,:),'LineWidth',12,'Color',Color_lines(1,:));
    h22 = plot(Line2_delta_list,Line2_R2_list(2,:),'LineWidth',12,'Color',Color_lines(2,:));
    h23 = plot(Line2_delta_list,Line2_R2_list(3,:),'LineWidth',12,'Color',Color_lines(3,:));    
    h24 = plot(Line2_delta_list,Line2_R3_list(1,:),'LineWidth',12,'Color',Color_lines(4,:));
    xlim([0,0.7])
    ylim([0,1.01]);
    set(gca,'xtick',[0,0.2,0.4,0.6],'xticklabel',{},'FontSize',32,'FontName','Times New Roman','Linewidth',4,'FontWeight','Bold');
    box on;
    TimeStep = Line2_delta_list(3) - Line2_delta_list(2);
    XlabRang = get(gca,'xlim');
    XlabMin = XlabRang(1);
    XlabMmax = XlabRang(2);
    YlabRang = get(gca,'ylim');
    YlabMmin = YlabRang(1);
    YlabMmax = YlabRang(2);
    FaceAlpha = 0.4;
    Part1 = fill(Line2_delta_list(1)+[0 0 6*TimeStep 6*TimeStep],[YlabMmin YlabMmax YlabMmax YlabMmin],...
                'r','FaceColor',Color_background(1,:),'EdgeColor','none','FaceAlpha',FaceAlpha);
    Part2 = fill(Line2_delta_list(2)+[2*TimeStep 2*TimeStep 25*TimeStep 25*TimeStep],[YlabMmin YlabMmax YlabMmax YlabMmin],...
                'r','FaceColor',Color_background(5,:),'EdgeColor','none','FaceAlpha',FaceAlpha);
    Part3 = fill(Line2_delta_list(2)+[25*TimeStep 25*TimeStep 30*TimeStep 30*TimeStep],[YlabMmin YlabMmax YlabMmax YlabMmin],...
                'r','FaceColor',Color_background(2,:),'EdgeColor','none','FaceAlpha',FaceAlpha);
    Part4 = fill(Line2_delta_list(2)+[30*TimeStep 30*TimeStep 35*TimeStep 35*TimeStep],[YlabMmin YlabMmax YlabMmax YlabMmin],...
                'r','FaceColor',Color_background(4,:),'EdgeColor','none','FaceAlpha',FaceAlpha);
    Part5 = fill(Line2_delta_list(2)+[35*TimeStep 35*TimeStep 93*TimeStep 93*TimeStep],[YlabMmin YlabMmax YlabMmax YlabMmin],...
                'r','FaceColor',Color_background(3,:),'EdgeColor','none','FaceAlpha',FaceAlpha);
    Part6 = fill(Line2_delta_list(2)+[93*TimeStep 93*TimeStep 136*TimeStep 136*TimeStep],[YlabMmin YlabMmax YlabMmax YlabMmin],...
                'r','FaceColor',Color_background(4,:),'EdgeColor','none','FaceAlpha',FaceAlpha);
    set(gca,'child',[h21 h22 h23 h24 Part1 Part2 Part3 Part4 Part5 Part6])
    leg = legend([h21 h22 h23 h24],'R^{(2)}_{12}','R^{(2)}_{13}','R^{(2)}_{23}','R^{(3)}_{123}');
    set(leg,'FontSize',20,'position',[0.570852018325497,0.274123460665358,0.077734373870771,0.080559755643089],...
                          'NumColumns',2);
    text(0.9,0.92,"(m)",'Units','normalized','FontSize',35,'FontName','Times New Roman','FontWeight','Bold');

    h4 = subplot('position',[0.57,0.049,0.4,0.218]);                  
    hold on
    h41 = plot(Line2_delta_list,Line2_LEs_list(3,:),'Linewidth',12,'Color',Color_lines(1,:));
    h42 = plot(Line2_delta_list,Line2_LEs_list(2,:),'Linewidth',12,'Color',Color_lines(2,:));
    h43 = plot(Line2_delta_list,Line2_LEs_list(1,:),'Linewidth',12,'Color',Color_lines(3,:));
    h44 = plot(Line2_delta_list,zeros(1,length(Line2_delta_list)),'-','Linewidth',3.5,'Color','k');      
    box on;
    xlim([0 0.7]);
    ylim([-0.55 0.045]);
    set(gca,'xtick',[0,0.2,0.4,0.6],'xticklabel',{'0','0.2','0.4','0.6'},'FontSize',32,'FontName','Times New Roman','Linewidth',4,'FontWeight','Bold');
    TimeStep = Line2_delta_list(3) - Line2_delta_list(2);
    XlabRang = get(gca,'xlim');
    XlabMin = XlabRang(1);
    XlabMmax = XlabRang(2);
    YlabRang = get(gca,'ylim');
    YlabMmin = YlabRang(1);
    YlabMmax = YlabRang(2);
    FaceAlpha = 0.4;
    Part1 = fill(Line2_delta_list(1)+[0 0 6*TimeStep 6*TimeStep],[YlabMmin YlabMmax YlabMmax YlabMmin],...
                'r','FaceColor',Color_background(1,:),'EdgeColor','none','FaceAlpha',FaceAlpha);
    Part2 = fill(Line2_delta_list(2)+[2*TimeStep 2*TimeStep 25*TimeStep 25*TimeStep],[YlabMmin YlabMmax YlabMmax YlabMmin],...
                'r','FaceColor',Color_background(5,:),'EdgeColor','none','FaceAlpha',FaceAlpha);
    Part3 = fill(Line2_delta_list(2)+[25*TimeStep 25*TimeStep 30*TimeStep 30*TimeStep],[YlabMmin YlabMmax YlabMmax YlabMmin],...
                'r','FaceColor',Color_background(2,:),'EdgeColor','none','FaceAlpha',FaceAlpha);
    Part4 = fill(Line2_delta_list(2)+[30*TimeStep 30*TimeStep 35*TimeStep 35*TimeStep],[YlabMmin YlabMmax YlabMmax YlabMmin],...
                'r','FaceColor',Color_background(4,:),'EdgeColor','none','FaceAlpha',FaceAlpha);
    Part5 = fill(Line2_delta_list(2)+[35*TimeStep 35*TimeStep 93*TimeStep 93*TimeStep],[YlabMmin YlabMmax YlabMmax YlabMmin],...
                'r','FaceColor',Color_background(3,:),'EdgeColor','none','FaceAlpha',FaceAlpha);
    Part6 = fill(Line2_delta_list(2)+[93*TimeStep 93*TimeStep 136*TimeStep 136*TimeStep],[YlabMmin YlabMmax YlabMmax YlabMmin],...
                'r','FaceColor',Color_background(4,:),'EdgeColor','none','FaceAlpha',FaceAlpha);
    set(gca,'child',[h44 h41 h42 h43 Part1 Part2 Part3 Part4 Part5 Part6])
    text(0.5,-0.15,'\delta','Units','normalized','FontSize',45,'FontName','Times New Roman','FontWeight','Bold');
    text(0.9146,0.8656,"(n)",'Units','normalized','FontSize',35,'FontName','Times New Roman','FontWeight','Bold');

%% ################ Plot rectangle and arrows ###########
for delta_ind = 1:5        
     if delta_ind == 1      
         pos = [0.00351562500001532 0.521180030257186 0.186328124999988 0.476976399394866]; 
         x_pos = [0.0710937528982075 0.090625];
         y_pos = [0.491435711505348 0.519667170953101];
         xx_pos = [0.0714814216445346 0.071481011520832];
         yy_pos = [0.491341204580108 0.0508041361510599];
         color_ind = 1;
     elseif delta_ind == 2
         pos = [0.204882812500017 0.521180030257186 0.186328124999988 0.476976399394866];     
         x_pos = [0.20351523084378 0.223046875000002];
         y_pos = [0.491435711505348 0.519667170953101];
         xx_pos = [0.203512343572914 0.203511938917528];
         yy_pos = [0.491341204580108 0.0508041361510599];
         color_ind = 3;
     elseif delta_ind == 3
         pos = [0.00351562500001532+0.2013671875000012*2 0.521180030257186 0.186328124999988 0.476976399394866];
         x_pos = [0.408986363717175 0.428515625000012];
         y_pos = [0.491435711505348 0.519667170953101];
         xx_pos = [0.408981792204971 0.40898168283865];
         yy_pos = [0.491341204580108 0.0508041361510599];
         color_ind = 2;
     elseif delta_ind == 4
        pos = [0.60839843750002 0.521180030257186 0.186328124999988 0.476976399394866];
        x_pos_reverse = [0.757814429487514 0.743359375000013];
        y_pos_reverse = [0.491435711505348 0.520423600605144];
        xx_pos = [0.758200226511288 0.758200107301999];
        yy_pos = [0.491341204580108 0.0508041361510599];
        color_ind = 3;
     elseif delta_ind == 5
        pos = [0.80898437500002 0.521180030257186 0.186328124999988 0.476976399394866];
        x_pos_reverse = [0.969536106927054 0.955078125000014];
        y_pos_reverse = [0.491435711505348 0.520423600605144];
        xx_pos = [0.970703111376081 0.970703043256487];
        yy_pos = [0.491341204580108 0.0508041361510599];
        color_ind = 4;
     end
     ano(delta_ind) = annotation('rectangle',pos,'Color',Color_background(color_ind,:),'LineWidth',5,...
            'LineStyle','-');
     annotation('line',xx_pos,yy_pos,'Color',[0.44,0.44,0.44],...
            'LineWidth',5,'LineStyle','-.');
     if (delta_ind == 4 || delta_ind == 5)
        annotation('arrow',x_pos_reverse,y_pos_reverse,'Color',[0,0,0],'LineWidth',6,'HeadWidth',20,'HeadStyle','plain','HeadLength',22);
     else
        annotation('arrow',x_pos,y_pos,'Color',[0,0,0],'LineWidth',6,'HeadWidth',20,'HeadStyle','plain','HeadLength',22);
     end
end