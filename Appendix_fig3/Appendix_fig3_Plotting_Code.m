%% ################ Load data ###########
clear all;clc;
Sup_R3_Data = load('.\Appendix_fig3_All_Data.mat');
Color_list = Sup_R3_Data.Color_list;
delta_Phi_R2_list = Sup_R3_Data.delta_Phi_R2_list;
delta_Phi_R3_list = Sup_R3_Data.delta_Phi_R3_list;
delta_dPhi_R2_list = Sup_R3_Data.delta_dPhi_R2_list;
delta_dPhi_R3_list = Sup_R3_Data.delta_dPhi_R3_list;
%% ################ Supplementaryy Meterial Figure3(a): phase differences ########### 
figure(3)
subplot(2,2,1,'position',[0.07,0.59,0.4,0.4])
    hold on
    for kk = 1:2
        plot(delta_Phi_R2_list(:,kk),'Linewidth',12,'Color',Color_list(kk,:)); 
    end
    plot(delta_Phi_R3_list(:,1),'Linewidth',12,'Color',Color_list(end,:));
    box on;
    xlim([245500,size(delta_dPhi_R2_list,1)])
    ylim([3.6,8.6])
    text(0.5,-0.15,'t','Units','normalized','FontSize',50,'FontName','Times New Roman','FontWeight','Bold');
    text(-0.1,0.46,'|\Delta\Phi|','Units','normalized','Rotation',90,'FontSize',45,'FontName','Times New Roman','FontWeight','Bold');
    leg = legend('$\rm{\bf{|\Delta\phi_{12}^{(2)}|}}$','$\rm{\bf{|\Delta\phi_{13}^{(2)}|}}$',...
                 '$\rm{\bf{|\Delta\phi_{123}^{(3)}|}}$');
    set(leg,'Interpreter','latex','FontName','Times New Roman','FontSize',32,'FontWeight','Bold',...
            'NumColumns',3,'Position',[0.070430875786071,0.591650194235661,0.219412874213929,0.058122876868727]);
    set(gca,'xscale','log','yscale','log','FontName','Times New Roman','FontSize',34,'FontWeight',...
            'Bold','Linewidth',6,'YTick',4:2:8,'YTickLabel',{'4','6','8'})
    text(-0.17,0.97,0,"(a)",'Units','normalized','FontSize',65,'FontName','Times New Roman','FontWeight','Bold');
    hold off;
%% ################ Supplementaryy Meterial Figure3(b): phase difference of oscillator 2 and 3 ########### 
subplot(2,2,2,'position',[0.57,0.59,0.40,0.40])
    plot(delta_Phi_R2_list(:,3),'Linewidth',12,'Color',Color_list(3,:));
    box on;
    xlim([245500,size(delta_dPhi_R2_list,1)]);
    ylim([2370,2418])
    text(0.5,-0.15,'t','Units','normalized','FontSize',50,'FontName','Times New Roman','FontWeight','Bold');
    leg = legend('$\rm{\bf{|\Delta\phi_{23}^{(2)}|}}$');
    set(leg,'Interpreter','latex','FontName','Times New Roman','FontSize',32,'FontWeight','Bold',...
            'Position',[0.570079070144942,0.592698795672363,0.071699599868723,0.05707427543202]);
    set(gca,'xscale','log','yscale','log','FontName','Times New Roman','FontSize',34,'FontWeight','Bold',...
            'Linewidth',6,'YTick',2380:10:2410,'YTickLabel',{'2380','2390','2400','2410'})
    text(-0.17,0.97,0,"(b)",'Units','normalized','FontSize',65,'FontName','Times New Roman','FontWeight','Bold')
%% ################ Supplementaryy Meterial Figure3(c): instantaneous ferquency differences ########### 
subplot(2,2,3,'position',[0.07,0.093,0.40,0.40])
    hold on
    for kk = 1:2
        plot(delta_dPhi_R2_list(:,kk),'Linewidth',12,'Color',Color_list(kk,:)); 
    end
    plot(delta_dPhi_R3_list(:,1),'Linewidth',12,'Color',Color_list(end,:))

    h1 = text(-0.1,0.43,'$\bf{\rm{\Delta \dot{\Phi}}}$','Units','normalized','Rotation',90);
    set(h1,'Interpreter','latex','FontSize',45,'FontName','Times New Roman','FontWeight','Bold');
    h2 = legend('$\rm{\bf{\Delta \dot{\phi}_{12}^{(2)}}}$','$\rm{\bf{\Delta \dot{\phi}_{13}^{(2)}}}$',...
                '$\rm{\bf{\Delta \dot{\phi}_{123}^{(3)}}}$');
    set(h2,'Interpreter','latex','FontName','Times New Roman','FontSize',32,'FontWeight','Bold',...
            'NumColumns',3,'Position',[0.070558001981004,0.09495619852897,0.191663440111345,0.057086161531544]);
    xlim([245500,size(delta_dPhi_R2_list,1)])
    ylim([-0.7,0.7])
    text(0.5,-0.15,'t','Units','normalized','FontSize',50,'FontName','Times New Roman','FontWeight','Bold');
    box on;
    set(gca,'xscale','log','FontName','Times New Roman','FontSize',34,'FontWeight','Bold',...
            'Linewidth',6,'YTick',[-0.7,-0.3,0,0.3,0.7],'YTickLabel',{'-0.7','-0.3','0','0.3','0.7'});
    text(-0.17,0.97,0,"(c)",'Units','normalized','FontSize',65,'FontName','Times New Roman','FontWeight','Bold')
    hold off;
%% ################ Supplementaryy Meterial Figure3(d): instantaneous ferquency differences of oscillator 2 and 3 ########### 
subplot(2,2,4,'position',[0.57,0.093,0.40,0.40])
    plot(delta_dPhi_R2_list(:,3),'Linewidth',12,'Color',Color_list(3,:));
    h1 = legend('$\rm{\bf{\Delta \dot{\phi}_{23}^{(2)}}}$');
    set(h1,'Interpreter','latex','FontName','Times New Roman','FontSize',32,'FontWeight','Bold',...
            'Position',[0.570404738461528,0.094737986781963,0.062407761538472,0.058817232582636]);
    xlim([245500,size(delta_dPhi_R2_list,1)])
    ylim([0,1])
    text(0.5,-0.15,'t','Units','normalized','FontSize',50,'FontName','Times New Roman','FontWeight','Bold');
    box on;
    set(gca,'xscale','log','FontName','Times New Roman','FontSize',34,'FontWeight','Bold',...
            'Linewidth',6,'YTick',0:0.2:1,'YTickLabel',{'0','0.2','0.4','0.6','0.8','1'})
    text(-0.17,0.97,0,"(d)",'Units','normalized','FontSize',65,'FontName','Times New Roman','FontWeight','Bold')
