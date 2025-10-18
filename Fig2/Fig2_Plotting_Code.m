%% ################ Create parallel pool ###########
clear all;clc;
if isempty(gcp('nocreate'))
    parpool(5);
end
%% ################ Load data ###########
R2_Data = load(".\Fig2_All_Data.mat");
omega_1_list = R2_Data.omega_1_list; 
omega_2_list = R2_Data.omega_2_list;
batch_size_sum = length(omega_1_list);
OverAll_state_r2_r3_list = R2_Data.OverAll_State_R2_R3_list;
color = R2_Data.color;
text_color = R2_Data.text_color;
alpha_ratio = R2_Data.alpha_ratio;
Position_ind = [0.285,0.928,0.015,0.05325;
                0.285,0.8748,0.015,0.0532;
                0.285,0.8216,0.015,0.0532;
                0.285,0.7684,0.015,0.0532;
                0.285,0.7152,0.015,0.0532];
%% ################ Figure2 (a) ########### 
figure(2)              
F_all = subplot('position',[0.13,0.715,0.152,0.265]);
    shading flat 
    set(gca, 'YGrid', 'on','GridLineStyle', '-.');
    set(gca,'gridlinestyle','-.');
    set(gcf,'color','w')
    grid off; box off;
    state_ = nan(batch_size_sum,batch_size_sum);
    c_all = imagesc(state_');           
    colormap(F_all,color);          
    set(gca,'CLim',[-1,3]);   
    axis xy;
    set(gca,'XTick',[],'YTick',[]);
    xticks([1 batch_size_sum]);
    xticklabels(arrayfun(@(x) num2str(x),round(omega_1_list([1 batch_size_sum]),3),'UniformOutput',false));
    yticks([1 batch_size_sum]);
    yticklabels(arrayfun(@(x) num2str(x),round(omega_2_list([1 batch_size_sum]),3),'UniformOutput',false));                
    text(-0.15,0.45,'\omega_2','Units','normalized','Rotation',90,'FontName','Times New Roman','FontSize',48,'FontWeight','Bold');              
    text(0.45,-0.1,'\omega_1','Units','normalized','FontName','Times New Roman','FontSize',48,'FontWeight','Bold');
    set(gca,'FontName','Times New Roman','FontSize',38,'FontWeight','Bold','linewidth',5);
    D_all = parallel.pool.DataQueue;
    D_all.afterEach(@(x) updateSurface(c_all,x));  
    alpha(c_all,alpha_ratio); 
    text(0.03,0.92,'(a)','Units','normalized','FontName','Times New Roman','FontSize',42,'FontWeight','Bold');
    
    parfor ii = 1:(batch_size_sum^2)  
       ii_ind = OverAll_state_r2_r3_list(ii,1);
       if abs(ii - ii_ind) < 1e-5
          send(D_all, [ii OverAll_state_r2_r3_list(ii,2)]);      
       end                          
    end
%% ################ Red and Blues lines in Figure2 (a) ########### 
hold on;
line([10,68],[7,239],'Color',[1,0,0],'Linewidth',3);
line([18,240],[6,228],'Color',[0.07,0.62,1],'Linewidth',3);
annotation('textbox',Position_ind(5,:),'EdgeColor',text_color(1,:),'BackgroundColor',text_color(1,:),...
                   'FaceAlpha',0.7,'String','AS','FontWeight','bold','FontSize',20,'FontName','Times New Roman',...
                   'FitBoxToText','off','EdgeColor','none','HorizontalAlignment','center','VerticalAlignment','middle');
annotation('textbox',Position_ind(4,:),'EdgeColor',text_color(5,:),'BackgroundColor',text_color(5,:),...
                   'FaceAlpha',0.7,'String','PT','FontWeight','bold','FontSize',20,'FontName','Times New Roman',...
                   'FitBoxToText','off','EdgeColor','none','HorizontalAlignment','center','VerticalAlignment','middle');
annotation('textbox',Position_ind(3,:),'EdgeColor',text_color(3,:),'BackgroundColor',text_color(3,:),...
                    'FaceAlpha',0.7,'String','PL','FontWeight','bold','FontSize',20,'FontName','Times New Roman',...
                   'FitBoxToText','off','EdgeColor','none','HorizontalAlignment','center','VerticalAlignment','middle');
annotation('textbox',Position_ind(2,:),'EdgeColor',text_color(4,:),'BackgroundColor',text_color(4,:),...
                    'FaceAlpha',0.7,'String','CL','FontWeight','bold','FontSize',20,'FontName','Times New Roman',...
                   'FitBoxToText','off','EdgeColor','none','HorizontalAlignment','center','VerticalAlignment','middle');
annotation('textbox',Position_ind(1,:),'EdgeColor',text_color(2,:),'BackgroundColor',text_color(2,:),...
                    'FaceAlpha',0.7,'String','CS','FontWeight','bold','FontSize',20,'FontName','Times New Roman',...
                   'FitBoxToText','off','EdgeColor','none','HorizontalAlignment','center','VerticalAlignment','middle');
hold off;
%% ################ Figure2 (c) ########### 
Line1_delta_list = R2_Data.Line1_delta_list;
Line1_epsilon2_list = R2_Data.Line1_epsilon2_list;
Line1_len_delta_list = length(Line1_delta_list);
Line1_len_C2_list = length(Line1_epsilon2_list);
Line1_state_r2_r3_list = R2_Data.Line1_State_R2_R3_list;

F_all_2 = subplot('position',[0.13,0.38,0.152,0.265]);
        shading flat 
        set(gca, 'YGrid', 'on','GridLineStyle', '-.');
        set(gca,'gridlinestyle','-.');
        set(gcf,'color','w')
        grid off; box off;
        state_ = nan([Line1_len_C2_list,Line1_len_delta_list]);
        c_all_2 = imagesc(state_');               
        colormap(F_all_2,color);          
        set(gca,'CLim',[-1,3]);  
        axis xy;
        set(gca,'XTick',[],'YTick',[]);
        xticks([1 Line1_len_C2_list]);
        xticklabels(arrayfun(@(x) num2str(x),round(Line1_epsilon2_list([1 Line1_len_C2_list]),3),'UniformOutput',false));
        yticks([1 Line1_len_delta_list]);
        yticklabels(arrayfun(@(x) num2str(x),round(Line1_delta_list([1 Line1_len_delta_list]),3),'UniformOutput',false));
        text(-0.15,0.45,'\delta','Units','normalized','Rotation',90,'FontName','Times New Roman','FontSize',52,'FontWeight','Bold');              
        text(0.45,-0.1,'\epsilon','Units','normalized','FontName','Times New Roman','FontSize',60,'FontWeight','Bold');   
        set(gca,'FontName','Times New Roman','FontSize',38,'FontWeight','Bold','linewidth',5);
        D_all_2 = parallel.pool.DataQueue;
        D_all_2.afterEach(@(x) updateSurface(c_all_2,x));   
        alpha(c_all_2,alpha_ratio);
        text(0.03,0.92,'(c)','Units','normalized','FontName','Times New Roman','FontSize',42,'FontWeight','Bold');

        for C2_ind = 1:Line1_len_C2_list
            parfor delta_ind = 1:Line1_len_delta_list              
                send(D_all_2, [(C2_ind-1)*(Line1_len_delta_list)+(delta_ind) Line1_state_r2_r3_list(C2_ind,delta_ind)]);
            end
        end
%% ################ Figure2 (e) ########### 
Line2_delta_list = R2_Data.Line2_delta_list;
Line2_epsilon2_list = R2_Data.Line2_epsilon2_list;
Line2_len_delta_list = length(Line2_delta_list);
Line2_len_C2_list = length(Line2_epsilon2_list);
Line2_state_r2_r3_list = R2_Data.Line2_State_R2_R3_list;

F_all_3 = subplot('position',[0.13,0.05,0.152,0.265]);
        shading flat 
        set(gca, 'YGrid', 'on','GridLineStyle', '-.');
        set(gca,'gridlinestyle','-.');
        set(gcf,'color','w')
        grid off; box off;
        state_ = nan([Line2_len_C2_list,Line2_len_delta_list]);
        c_all_3 = imagesc(state_');      
        colormap(F_all_3,color);          
        set(gca,'CLim',[-1,3]);  
        axis xy;
        set(gca,'XTick',[],'YTick',[]);
        xticks([1 Line2_len_C2_list]);
        xticklabels(arrayfun(@(x) num2str(x),round(Line2_epsilon2_list([1 Line2_len_C2_list]),3),'UniformOutput',false));
        yticks([1 Line2_len_delta_list]);
        yticklabels(arrayfun(@(x) num2str(x),round(Line2_delta_list([1 Line2_len_delta_list]),3),'UniformOutput',false));
        text(-0.15,0.45,'\delta','Units','normalized','Rotation',90,'FontName','Times New Roman','FontSize',52,'FontWeight','Bold');              
        text(0.45,-0.1,'\epsilon','Units','normalized','FontName','Times New Roman','FontSize',60,'FontWeight','Bold');           
        set(gca,'FontName','Times New Roman','FontSize',38,'FontWeight','Bold','linewidth',5);
        D_all_3 = parallel.pool.DataQueue;
        D_all_3.afterEach(@(x) updateSurface(c_all_3,x));   
        alpha(c_all_3,alpha_ratio);
        text(0.03,0.92,'(e)','Units','normalized','FontName','Times New Roman','FontSize',42,'FontWeight','Bold');

        for C2_ind = 1:Line2_len_C2_list
            parfor delta_ind = 1:Line2_len_delta_list
                send(D_all_3, [(C2_ind-1)*Line2_len_delta_list+delta_ind Line2_state_r2_r3_list(C2_ind,delta_ind)]);
            end
        end

%% ####################################### Frequency #############################
%% ################ Figure2 (b) ########### 
OverAll_Basin_Sync_Freq = R2_Data.OverAll_Basin_Sync_Freq;
   F_Basin_Overall = subplot('position',[0.35,0.715,0.152,0.265]);
    shading flat 
    set(gca, 'YGrid', 'on','GridLineStyle', '-.');
    set(gca,'gridlinestyle','-.');
    set(gcf,'color','w')
    grid off; box off;
    state_ = nan(batch_size_sum,batch_size_sum);
    c_Basin_Overall = imagesc(state_');           
    cmap = [0.95 0.95 0.95;parula];
    colormap(F_Basin_Overall,cmap)
    set(gca,'Clim',[0,1])
    c = colorbar;
    set(c,'YTick',[0 0.5 1],'position',[0.504796875000009,0.713958547655069,0.0083,0.268])
    axis xy;
    set(gca,'XTick',[],'YTick',[]);
    xticks([1 batch_size_sum]);
    xticklabels(arrayfun(@(x) num2str(x),round(omega_1_list([1 batch_size_sum]),3),'UniformOutput',false));
    yticks([1 batch_size_sum]);
    yticklabels(arrayfun(@(x) num2str(x),round(omega_2_list([1 batch_size_sum]),3),'UniformOutput',false));                                  
    text(-0.15,0.45,'\omega_2','Units','normalized','Rotation',90,'FontName','Times New Roman','FontSize',48,'FontWeight','Bold');              
    text(0.45,-0.1,'\omega_1','Units','normalized','FontName','Times New Roman','FontSize',48,'FontWeight','Bold');
    set(gca,'FontName','Times New Roman','FontSize',38,'FontWeight','Bold','linewidth',5);
    D_Basin_Overall = parallel.pool.DataQueue;
    D_Basin_Overall.afterEach(@(x) updateSurface(c_Basin_Overall,x));  
    text(0.03,0.92,'(b)','Units','normalized','FontName','Times New Roman','FontSize',42,'FontWeight','Bold');
    text(1.027570694087403,1.0419,'P','Units','normalized','FontName','Times New Roman','FontSize',24,'FontWeight','Bold');
    for ii = 1:batch_size_sum
        parfor jj = 1:batch_size_sum
            send(D_Basin_Overall,[(ii-1)*batch_size_sum+jj OverAll_Basin_Sync_Freq(ii,jj)]);
        end
    end
%% ################ Figure2 (d) ########### 
Line1_Basin_delta_list = R2_Data.Line1_Basin_delta_list;
Line1_Basin_epsilon2_list = R2_Data.Line1_Basin_epsilon2_list;
Line1_Basin_len_C2_list = length(Line1_Basin_epsilon2_list);
Line1_len_delta_list = length(Line1_Basin_delta_list);
Line1_Basin_Sync_Freq = R2_Data.Line1_Basin_Sync_Freq;

F_Basin_Line1 = subplot('position',[0.35,0.38,0.152,0.265]);
    shading flat 
    set(gca, 'YGrid', 'on','GridLineStyle', '-.');
    set(gca,'gridlinestyle','-.');
    set(gcf,'color','w')
    grid off; box off;
    state_ = nan([Line1_Basin_len_C2_list,Line1_len_delta_list]);
    c_Basin_Line1 = imagesc(state_');           
    cmap = [0.95 0.95 0.95;parula];
    colormap(F_Basin_Line1,cmap)
    set(gca,'Clim',[0,1])  
    axis xy;
    set(gca,'XTick',[],'YTick',[]); 
    xticks([1 Line1_Basin_len_C2_list]);
    xticklabels(arrayfun(@(x) num2str(x),round(Line1_Basin_epsilon2_list([1 Line1_Basin_len_C2_list]),3),'UniformOutput',false));
    yticks([1 Line1_len_delta_list]);
    yticklabels(arrayfun(@(x) num2str(x),round(Line1_Basin_delta_list([1 Line1_len_delta_list]),3),'UniformOutput',false));      
    text(-0.15,0.45,'\delta','Units','normalized','Rotation',90,'FontName','Times New Roman','FontSize',52,'FontWeight','Bold');              
    text(0.45,-0.1,'\epsilon','Units','normalized','FontName','Times New Roman','FontSize',60,'FontWeight','Bold');                   
    set(gca,'FontName','Times New Roman','FontSize',38,'FontWeight','Bold','linewidth',5);
    D_Basin_Line1 = parallel.pool.DataQueue;
    D_Basin_Line1.afterEach(@(x) updateSurface(c_Basin_Line1,x));   
    text(0.03,0.92,'(d)','Units','normalized','FontName','Times New Roman','FontSize',42,'FontWeight','Bold');
      
    for ii = 1:Line1_Basin_len_C2_list      
        parfor jj = 1:Line1_len_delta_list
            send(D_Basin_Line1,[(ii-1)*Line1_len_delta_list+jj Line1_Basin_Sync_Freq(ii,jj)]);
        end    
    end

%% ################ Figure2 (f) ########### 
Line2_Basin_delta_list = R2_Data.Line2_Basin_delta_list;
Line2_Basin_epsilon2_list = R2_Data.Line2_Basin_epsilon2_list;
Line2_Basin_len_C2_list = length(Line2_Basin_epsilon2_list);
Line2_Basin_len_delta_list = length(Line2_Basin_delta_list);
Line2_Basin_Sync_Freq = R2_Data.Line2_Basin_Sync_Freq;

F_Basin_Line2 = subplot('position',[0.35,0.05,0.152,0.265]);
    shading flat 
    set(gca, 'YGrid', 'on','GridLineStyle', '-.');
    set(gca,'gridlinestyle','-.');
    set(gcf,'color','w')
    grid off; box off;
    state_ = nan([Line2_Basin_len_C2_list,Line2_Basin_len_delta_list]);
    c_Basin_Line2 = imagesc(state_');           
    cmap = [0.95 0.95 0.95;parula];
    colormap(F_Basin_Line2,cmap)
    set(gca,'Clim',[0,1])
    axis xy;
    set(gca,'XTick',[],'YTick',[]);
    xticks([1 Line2_Basin_len_C2_list]);
    xticklabels(arrayfun(@(x) num2str(x),round(Line2_Basin_epsilon2_list([1 Line2_Basin_len_C2_list]),3),'UniformOutput',false));
    yticks([1 Line2_Basin_len_delta_list]);
    yticklabels(arrayfun(@(x) num2str(x),round(Line2_Basin_delta_list([1 Line2_Basin_len_delta_list]),3),'UniformOutput',false));       
    text(-0.15,0.45,'\delta','Units','normalized','Rotation',90,'FontName','Times New Roman','FontSize',52,'FontWeight','Bold');              
    text(0.45,-0.1,'\epsilon','Units','normalized','FontName','Times New Roman','FontSize',60,'FontWeight','Bold');                   
    set(gca,'FontName','Times New Roman','FontSize',38,'FontWeight','Bold','linewidth',5);
    D_Basin_Line2 = parallel.pool.DataQueue;
    D_Basin_Line2.afterEach(@(x) updateSurface(c_Basin_Line2,x));   
    text(0.03,0.92,'(f)','Units','normalized','FontName','Times New Roman','FontSize',42,'FontWeight','Bold');
      
    for ii = 1:length(Line2_Basin_epsilon2_list)      
        parfor jj = 1:length(Line2_Basin_delta_list)
            send(D_Basin_Line2,[(ii-1)*(length(Line2_Basin_delta_list))+jj Line2_Basin_Sync_Freq(ii,jj)]);
        end      
    end