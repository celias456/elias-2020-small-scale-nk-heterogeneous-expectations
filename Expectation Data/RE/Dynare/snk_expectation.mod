/*
Simple NK Model
*/
  
  
%Endogenous Variables
var
x           ${x}$                   (long_name='Output gap')
pi          ${\pi}$                 (long_name='Inflation')
i           ${i}$                   (long_name='Nominal interest rate')
u_x         ${u^x}$                 (long_name='Aggregate demand shock process')
u_pi        ${u^pi}$                (long_name='Aggregate supply shock process')

% Measurement Equation Variables
EGAP              ${EGAP}$                      (long_name='Expected Output gap')  
EINFL             ${EINFL}$                     (long_name='Expected Inflation')
INT               ${INT}$                       (long_name='Federal funds rate')  
;

%Exogenous Variables
varexo
varepsilon_x       ${\varepsilon^x}$        (long_name='Aggregate demand shock')
varepsilon_pi      ${\varepsilon^pi}$       (long_name='Aggregate supply shock')
varepsilon_i       ${\varepsilon^i}$        (long_name='Monetary policy shock')
;

%Parameters
parameters
sigma        ${\sigma}$          (long_name='Household power utility parameter')
beta         ${\beta}$           (long_name='Household discount factor')
kappa        ${\beta}$           (long_name='Slope of New Keynesian Phillips curve')
i_x          ${r_x}$             (long_name='Monetary policy rule sensitivity to expected output gap')
i_pi         ${r_pi}$            (long_name='Monetary policy rule sensitivity to expected inflation')
rho_x        ${\rho_x}$          (long_name='First-order autocorrelation of aggregate demand shock process')
rho_pi       ${\rho_pi}$         (long_name='First-order autocorrelation of aggregate supply shock process')
;

% Estimated Parameters Initialization

shocks;
var varepsilon_x; stderr 1;
var varepsilon_pi; stderr 1;
var varepsilon_i; stderr 1;
end;

sigma = 2;
beta = 0.99;
kappa = 0.5;
i_x = 0.5;
i_pi = 1.5;
rho_x = 0.49;
rho_pi = 0.49;


model(linear);
[name='Dynamic IS curve, eq. (1)']
x = x(+1) - (sigma^-1)*(i-pi(+1)) + u_x;

[name='New Keynesian Phillips curve, eq. (2)']
pi = beta*pi(+1) + kappa*x + u_pi;

[name='Monetary policy rule, eq. (3)']
i = i_x*x(+1) + i_pi*pi(+1) + varepsilon_i;

[name='Law of motion for aggregate demand shock process, eq. (4)']
u_x = rho_x*u_x(-1) + varepsilon_x;

[name='Law of motion for aggregate supply shock process, eq. (5)']
u_pi = rho_pi*u_pi(-1) + varepsilon_pi;

[name='Measurement equation for output gap, eq. (6)']
EGAP = x(+1);

[name='Measurement equation for inflation, eq. (7)']
EINFL = pi(+1);

[name='Measurement equation for output gap, eq. (8)']
INT = i;


end;

resid;
steady;
check;

estimated_params;
stderr varepsilon_x, inv_gamma_pdf, 1, 0.5;
stderr varepsilon_pi, inv_gamma_pdf, 1, 0.5;
stderr varepsilon_i, inv_gamma_pdf, 1, 0.5;
sigma, gamma_pdf, 2, 0.5;
beta, beta_pdf, 0.99, 0.01;
kappa, uniform_pdf, , , 0, 1;
i_x, normal_pdf, 0.5, 0.25;
i_pi, normal_pdf, 1.5, 0.25;
rho_x, uniform_pdf, , , 0, 0.97;
rho_pi, uniform_pdf, , , 0, 0.97;
end;

varobs EGAP EINFL INT;

%Use this command to compare the policy and transition functions and the value of the log posterior with my code
%stoch_simul(irf=0,nocorr,nomoments);
%estimation(nograph,datafile=snk_data_pre_great_moderation_expectation,first_obs = 2,mh_replic=0,mh_nblocks=1,mode_compute=0);
%estimation(nograph,datafile=snk_data_great_moderation_expectation,first_obs = 2,mh_replic=0,mh_nblocks=1,mode_compute=0);
%estimation(nograph,datafile=snk_data_pre_great_recession_expectation,first_obs = 2,mh_replic=0,mh_nblocks=1,mode_compute=0);

%Use this command to get values of the parameters, the MH proposal distribution variance matrix, and the log posterior kernal at the mode of the log posterior kernel
%estimation(datafile=snk_data_pre_great_moderation_expectation,first_obs = 2,mh_replic=0,mh_nblocks=1,mode_compute=6);
%estimation(datafile=snk_data_great_moderation_expectation,first_obs = 2,mh_replic=0,mh_nblocks=1,mode_compute=6);
estimation(datafile=snk_data_pre_great_recession_expectation,first_obs = 2,mh_replic=0,mh_nblocks=1,mode_compute=6);

%Use this command to estimate the model
%estimation(datafile=snk_data_pre_great_moderation_expectation,first_obs = 2,mh_replic=300000,mh_nblocks=1,mh_drop=0.2,mode_compute=6);
%estimation(datafile=snk_data_great_moderation_expectation,first_obs = 2,mh_replic=300000,mh_nblocks=1,mh_drop=0.2,mode_compute=6);
%estimation(datafile=snk_data_pre_great_recession_expectation,first_obs = 2,mh_replic=300000,mh_nblocks=1,mh_drop=0.2,mode_compute=6);
%generate_trace_plots(1);

