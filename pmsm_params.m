%% pmsm_params.m  -  Motor parameters for the PMSM + FOC project
pmsm = mcb.getPMSMParameters('Teknic2310P');

tau_e  = pmsm.Ld / pmsm.Rs;
Kt_chk = 1.5 * pmsm.p * pmsm.FluxPM;
T_chk  = pmsm.Kt * pmsm.I_rated;
f_e    = pmsm.N_max/60 * pmsm.p;
Vbemf  = pmsm.Ke * pmsm.N_max/1000;

fprintf('Electrical time constant : %.2f ms\n', tau_e*1e3);
fprintf('Kt  computed / given     : %.4f / %.4f Nm/A\n', Kt_chk, pmsm.Kt);
fprintf('T_rated computed / given : %.4f / %.4f Nm\n', T_chk, pmsm.T_rated);
fprintf('Electrical freq @ N_max  : %.0f Hz\n', f_e);
fprintf('Back-EMF @ N_max         : %.1f V\n', Vbemf);