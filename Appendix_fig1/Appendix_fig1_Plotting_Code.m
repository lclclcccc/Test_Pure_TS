%% ################ Load data ###########
clear all;clc;
Sup_R1_Data = load('.\Appendix_fig1_All_Data.mat');
color_list  = Sup_R1_Data.color_list;
Color_lines = Sup_R1_Data.Color_lines;
alpha_ratio = Sup_R1_Data.alpha_ratio;
omega_1_list = Sup_R1_Data.omega_1_list; 
omega_2_list = Sup_R1_Data.omega_2_list;
batch_size_sum = length(omega_1_list);
OverAll_State_R2_R3_list = Sup_R1_Data.OverAll_State_R2_R3_list;
%% ################ Supplementaryy Meterial Figure1(a) ########### 
figure(1)
F_all = subplot('position',[0.05,0.073,0.45,0.78]);
    shading flat 
    set(gca, 'YGrid', 'on','GridLineStyle', '-.');
    set(gca,'gridlinestyle','-.');
    set(gcf,'color','w')
    grid off; box off;
    state_ = nan(batch_size_sum,batch_size_sum);
    c_all = imagesc(state_');               
    colormap(F_all,color_list);          
    set(gca,'CLim',[-1,3]);   
    axis xy;
    set(gca,'XTick',[],'YTick',[]);
    xticks([1 batch_size_sum]);
    xticklabels(arrayfun(@(x) num2str(x),round(omega_1_list([1 batch_size_sum]),3),'UniformOutput',false));
    yticks([1 batch_size_sum]);
    yticklabels(arrayfun(@(x) num2str(x),round(omega_2_list([1 batch_size_sum]),3),'UniformOutput',false));                
    set(gca,'FontName','Times New Roman','FontSize',35,'FontWeight','Bold','linewidth',4);
    D_all = parallel.pool.DataQueue;
    D_all.afterEach(@(x) updateSurface(c_all,x));  
    alpha(c_all,alpha_ratio); 
    text(-0.11,1.01,'(a)','Units','normalized','FontName','Times New Roman','FontSize',35,'FontWeight','Bold');
    text(0.5,-0.055,'\omega_1','Units','normalized','FontName','Times New Roman','FontSize',42,'FontWeight','Bold');
    text(-0.08,0.5,'\omega_2','Units','normalized','Rotation',90,'FontName','Times New Roman','FontSize',42,'FontWeight','Bold');
    parfor ii = 1:(batch_size_sum^2)
       ii_ind = OverAll_State_R2_R3_list(ii,1);
       if abs(ii - ii_ind) < 1e-5
          send(D_all, [ii OverAll_State_R2_R3_list(ii,2)]);   
       end
    end
    hold on;
    line([10,68],[7,239],'Color',[1,0,0],'Linewidth',3);
    line([18,240],[6,228],'Color',[0.07,0.62,1],'Linewidth',3);
    hold off;
%% ################ Supplementaryy Meterial Figure1(b) : phase difference based on the model coefficients ########### 
RealPars_R2_list = Sup_R1_Data.RealPars_R2_list;
R3_list = Sup_R1_Data.R3_list;
h1 = subplot(2,2,2,'position',[0.56,0.47,0.435,0.38]);
hold on  
    for ii = 1:3
        h1_list(ii) = plot(RealPars_R2_list(:,ii),'Linewidth',12,'Color',Color_lines(ii,:));
    end  
    h1_list(4) = plot(R3_list(:,1),'LineWidth',12,'Color',Color_lines(4,:));
    ylim([2.037,20370]);
    set(gca,'XTick',[1e0,1e2,1e4,1e6],'XTickLabel',{},'YTick',[10,1e4],'YTickLabel',{'10^{1}','10^{4}'},...
             'xscale','log','yscale','log','FontSize',32,'FontName','Times New Roman','Linewidth',6,'FontWeight','Bold');
    box on;
    set(gca,'child',[h1_list(2) h1_list(3) h1_list(1) h1_list(4)])     
    leg = legend([h1_list(1) h1_list(2) h1_list(3) h1_list(4)],...
            '|\Delta\Phi_{12}^{(2)}|','|\Delta\Phi_{13}^{(2)}|','|\Delta\Phi_{23}^{(2)}|','|\Delta\Phi_{123}^{(3)}|',...
            'Numcolumns',2,'Position',[0.549608118780998,0.712074068714485,0.157505770382099,0.157098116543696]);
    text(-0.11,1.01,"(b)",'Units','normalized','FontSize',35,'FontName','Times New Roman','FontWeight','Bold');  
    text(-0.095,0.38,'|\Delta\Phi|','Units','normalized','Rotation',90,'FontSize',35,'FontName','Times New Roman','FontWeight','Bold');
%% ################ Supplementaryy Meterial Figure1(c) : phase difference based on the coefficients obtained from order parameters ########### 
ErgodicPars_R2_list = Sup_R1_Data.ErgodicPars_R2_list;
h2 = subplot(2,2,4,'position',[0.56,0.062,0.435,0.4]);
    hold on
    for ii = 1:3
        h2_list(ii) = plot(ErgodicPars_R2_list(:,ii),'Linewidth',12,'Color',Color_lines(ii,:));
    end   
    h2_list(4) = plot(R3_list(:,1),'LineWidth',12,'Color',Color_lines(4,:));
    set(gca,'XTick',[1e0,1e2,1e4,1e6],'XTickLabel',{'10^{0}','10^{2}','10^{4}','10^{6}'},...
            'YTick',[1e0,1e4],'YTickLabel',{'10^{0}','10^{4}'},...
        'xscale','log','yscale','log','FontSize',32,'FontName','Times New Roman','Linewidth',6,'FontWeight','Bold');
    box on;
    ylim([1,20000]);
    set(gca,'child',[h2_list(2) h2_list(3) h2_list(1) h2_list(4)]) 
    text(0.5,-0.1,'t','Units','normalized','FontSize',42,'FontName','Times New Roman','FontWeight','Bold'); 
    text(-0.06,0.38,'|\Delta\Phi|','Units','normalized','Rotation',90,'FontSize',35,'FontName','Times New Roman','FontWeight','Bold');
    text(-0.11,1.01,"(c)",'Units','normalized','FontSize',35,'FontName','Times New Roman','FontWeight','Bold');
%% ################ Supplementaryy Meterial Black dot in Figure1(a) ###########
rectangle('Parent',F_all,'Position',[20.5 19.5 3 3],...
          'AlignVertexCenters','on',...
          'LineWidth',2,...
          'EdgeColor',[0.149019607843137 0.149019607843137 0.149019607843137],...
          'FaceColor',[0.149019607843137 0.149019607843137 0.149019607843137]);

