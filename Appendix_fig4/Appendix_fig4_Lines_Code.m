%% ################ Load data ###########
clear all;clc;
Sup_R4_Data = load('.\Appendix_fig4_Lines_All_Data.mat');
Tag_list = Sup_R4_Data.Tag_list;
Color_surface = Sup_R4_Data.Color_surface;
Pos_list = Sup_R4_Data.Pos_list;
interpoint_markersize_list = Sup_R4_Data.interpoint_markersize_list;
linewidth_list = Sup_R4_Data.linewidth_list;
poincare_points_list = Sup_R4_Data.poincare_points_list;
theta_point_list = Sup_R4_Data.theta_point_list;
skip_point_list = Sup_R4_Data.skip_point_list;
p_list = Sup_R4_Data.p_list;
%% ################ Supplementaryy Meterial Figure4(a)-(c): phase trajectories of 5 states ########### 
figure(4);
for delta_ind = 1:5
subplot('position',Pos_list(delta_ind,:));
     skip_point = skip_point_list{delta_ind};
     start_skip_ind = skip_point(1,1);
     end_skip_ind = skip_point(1,2);

     plot3(theta_point_list{delta_ind}(start_skip_ind:end_skip_ind,1),theta_point_list{delta_ind}(start_skip_ind:end_skip_ind,2),...
           theta_point_list{delta_ind}(start_skip_ind:end_skip_ind,3),'Color',Color_surface,'Linewidth',linewidth_list(delta_ind));
     hold on
     for ii = 2:size(skip_point,1)
         
         start_skip_ind = skip_point(ii,1);
         end_skip_ind = skip_point(ii,2);

         plot3(theta_point_list{delta_ind}(start_skip_ind:end_skip_ind,1),theta_point_list{delta_ind}(start_skip_ind:end_skip_ind,2),...
               theta_point_list{delta_ind}(start_skip_ind:end_skip_ind,3),'Color',Color_surface,'Linewidth',linewidth_list(delta_ind));
     end
     plot3(theta_point_list{delta_ind}(1,1),theta_point_list{delta_ind}(1,2),theta_point_list{delta_ind}(1,3),...
           'o','Markersize',10,'MarkerFaceColor',[0,1,0],'Color',[0,1,0]);   
    if delta_ind == 1
       plot3(theta_point_list{delta_ind}(end,1),theta_point_list{delta_ind}(end,2),theta_point_list{delta_ind}(end,3),'o','Markersize',10,'MarkerFaceColor',[1 0 0],'Color',[1 0 0]);%[1 0 0]
    else
       plot3(theta_point_list{delta_ind}(end,1),theta_point_list{delta_ind}(end,2),theta_point_list{delta_ind}(end,3),'Color',Color_surface);%[1 0 0]
    end
    box on
    %% ################ Supplementaryy Meterial Figure4(a)-(c): intersecting planes of 5 states ########### 
    p = p_list(delta_ind);
    x_fill = [-p,-p,-p,-p];
    y_fill = [0 2*pi 2*pi 0];
    z_fill = [0 0 2*pi 2*pi];
    fill3(x_fill,y_fill,z_fill,[1 1 1],'linewidth',5,'FaceAlpha',0.5,'EdgeColor',[0.58,0.78,0.92]);
    %% ################ Supplementaryy Meterial Figure4(a)-(c): poincare sections of 5 states ########### 
    H = plot3(poincare_points_list{delta_ind}(:,1),poincare_points_list{delta_ind}(:,2),poincare_points_list{delta_ind}(:,3));
    set(H,'linestyle','none','marker','.','linewidth',2,'markerSize',interpoint_markersize_list(delta_ind),...
           'Color',[0.58,0.78,0.92])
    set(gca,'xlim',[0,2*pi+1],'xtick',[0 2*pi]);
    set(gca,'ylim',[0,2*pi],'ytick',[0 2*pi]);
    set(gca,'zlim',[0,2*pi],'ztick',[0 2*pi]);
    set(gca,'XTickLabel',{'0','2\pi'})
    set(gca,'YTickLabel',{'0','2\pi'})
    set(gca,'ZTickLabel',{'0','2\pi'})
    set(gca,'Linewidth',4,'FontName','Times New Roman','FontSize',36,'FontWeight','Bold')
    set(gca,'XDir','reverse');
    set(gca,'YDir','reverse');
    text(0.75,-0.06,'\theta_1','Units','normalized','FontSize',40,'FontName','Times New Roman','FontWeight','Bold');
    text(0.04,0.02,'\theta_2','Units','normalized','FontSize',40,'FontName','Times New Roman','FontWeight','Bold');
    text(-0.15,0.5,'\theta_3','Units','normalized','FontSize',40,'FontName','Times New Roman','FontWeight','Bold','Rotation',90);
    ax = gca;
    ax.BoxStyle = 'full';
    text(-0.25,1,num2str(Tag_list{delta_ind}),'Units','normalized','FontSize',50,'FontName','Times New Roman','FontWeight','Bold');
end
