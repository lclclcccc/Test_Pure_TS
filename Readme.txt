All folders, excluding folder fig2, comprise a pair of files—specifically, a plotting code file (.m) and its associated data file (.mat).
To support parallel computing, the fig2 folder additionally contains an updateSurface.m file for use with the parfor command.

The file Fig1_Code.m in the Fig1 folder is used to generate Figure 1 in main manuscript, which illustrates the detailed characteristics of five system states.
The Fig1_All_Data.mat stores the data utilized by Fig1_Code.m and contains 16 variables.
Among these variables:
	deta_list_R stores the phase differences for panels (a) to (e) of Figure 1.
	Map_list contains trajectory intersections corresponding to panels (f) to (j) of Figure 1.
	Line1_delta_list defines the delta parameter range for panels (k) and (l).
	Line1_R2_list and Line1_R3_list represent the pairwise and triplet order parameters varying with delta in panel (k), respectively.
	Line1_LEs_list stores the Lyapunov exponents of the system shown in panel (l).
Similarly, Line2_delta_list, Line2_R2_list, Line2_R3_list, and Line2_LEs_list provide the results used in panels (m) and (n) of Figure 1.

Fig2_Code.m in the Fig2 folder generates Figure 2 of the main manuscript, illustrating the emergence conditions of pure triplet synchronization.
In Fig2_All_Data.mat:
	OverAll_State_R2_R3_list records the system states across the parameter space spanned by omega_1_list and omega_2_list, corresponding to Figure 2(a) in the main manuscript.
	Line1_State_R2_R3_list captures the synchronization state in the (Line1_epsilon2_list, Line1_delta_list) parameter plane, as shown in panel (c) of Figure 2.
	Line2_State_R2_R3_list captures the synchronization state in the (Line2_epsilon2_list, Line2_delta_list) parameter plane, as shown in panel (e) of Figure 2.
	OverAll_Basin_Sync_Freq, Line1_Basin_Sync_Freq, and Line2_Basin_Sync_Freq quantify the occurrence probabilities of pure triplet synchronization under varying natural frequency and coupling strength conditions, 
	corresponding to panels (b), (d), and (f) of Figure 2.

Fig3_Code.m in the Fig3 folder generates Figure 3 of the main manuscript.
In Fig3_All_Data.mat:
	sigma_Count_pairwise_list and sigma_Count_triplet_list represent the numbers of observed pairwise and triplet locking groups as functions of sigma_list, 
	corresponding to the green and blue lines in Figure 3(a), respectively.
	sigma_ratio_PT_list denotes the ratio of pure triplet lockings, represented by the red line in Figure 3(a).
	Similarly, when considering the effects of coupling strength, epsilon2_Count_pairwise_list, epsilon2_Count_triplet_list, and epsilon2_ratio_PT_list provide the data used in Figure 3(b).

Fig4_Code.m in the Fig4 folder generates Figure 4 of the main manuscript.
Fig4_All_Data.mat includes computational results for both the FitzHugh-Nagumo (FHN) and Rössler systems.
Rossler_R2_list and Rossler_R3_list represent the order parameters varying with coupling strength (Rossler_epsilon_list), as shown in Figure 4(a).
With the exception of color_list, all remaining variables store results corresponding to the FHN system.

Appendix_fig1_Code.m in the Appendix_fig1 folder generates Figure 1 in the Supplementary Material.
The file Appendix_fig1_All_Data.mat contains the following datasets:
	OverAll_State_R2_R3_list: synchronization states in the omega_1-omega_2 parameter plane, corresponding to panel (a) of the figure1.
	RealPars_R2_list: Temporal evolution of phase differences computed using the actual parameters of the coupled Kuramoto model, corresponding to panel (b) of the figure1.
	ErgodicPars_R2_list: Temporal evolution of phase differences reconstructed from order parameter dynamics, corresponding to panel (c) of the figure1.

Appendix_fig2_Code.m in the Appendix_fig2 folder generates Figure 2 of the Supplementary Material.
Appendix_fig2_All_Data.mat contains the data required for determining phase-locking coefficients:
	theta_list: Phase values for all oscillators.
	dtheta_dt_list: Instantaneous frequency values for all oscillators

Appendix_fig3_Code.m in the Appendix_fig3 folder generates Figure 3 of the Supplementary Material.
Appendix_fig3_All_Data.mat contains the data required for verifying phase-locking relationships:
	dtheta_Phi_R2_list: Pairwise phase differences.
	dtheta_dPhi_R2_list: Instantaneous frequencies corresponding to pairwise phase differences.
	dtheta_Phi_R3_list: Triplet phase differences.
	dtheta_dPhi_R3_list: Instantaneous frequencies corresponding to triplet phase differences.

Appendix_fig4_Code.m in the Appendix_fig4 directory generates Figure 4 of the Supplementary Material.
Appendix_fig4_All_Data.mat contains trajectory data for the five system states discussed in the main manuscript.
The variable theta_point_list stores the phase trajectories of these five states, while p_list defines the intersecting plane used for Poincaré analysis, 
with the corresponding intersection points recorded in poincare_points_list.

Appendix_fig5_Code.m in the Appendix_fig5 directory generates Figure 5 of the Supplementary Material.
Appendix_fig5_All_Data.mat contains phase-locking data for systems with 4 and 5 oscillators:
	N4_R2_list, N4_R3_list: Order parameters for the 4-oscillator system varying with N4_delta_list.
	N5_R2_list, N5_R3_list: Order parameters for the 5-oscillator system varying with N5_delta_list.
	N4_LEs_list: Lyapunov exponents for the 4-oscillator system.
	N5_LEs_list: Lyapunov exponents for the 5-oscillator system.




