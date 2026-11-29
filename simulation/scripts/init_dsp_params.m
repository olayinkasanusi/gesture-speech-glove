Fs = 100;
Ts = 1 / Fs;
Win_len = 20;

R_flat = 10e3;
R_bent = 30e3;
R_mid  = (R_flat + R_bent) / 2;
R_amp  = (R_bent - R_flat) / 2;
R_filt = 1000;
R_adc_in = 100000;
R_div = 47000;

f_gesture = 2.0;

f_tremor   = 6.5;
R_tremor   = 800;

adc_bits = 12;
Vref     = 3.3;
LSB      = Vref / (2^adc_bits);
adc_noise_var = 25;

Fc_dig    = 8.0;
alpha_iir = (2 * pi * Fc_dig * Ts) / (1 + 2 * pi * Fc_dig * Ts);
den_iir   = [1, -(1 - alpha_iir)];

ADC_flat = 2643;
ADC_bent = 1291;

V_dd = 3.3;