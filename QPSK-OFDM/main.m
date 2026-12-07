
clc;
clear;
close all;

%% =========================================================
%                  SYSTEM PARAMETERS
% ==========================================================

N = 64;                  % Number of subcarriers
Nsym = 1000;             % Number of OFDM symbols
Ncp = 16;                % Cyclic prefix length
M = 4;                   % QPSK modulation order

SNR_range = 0:1:20;      % BER calculation: 21 points

% Constellation visualization: exactly 5 points
constellation_SNR = [0 5 10 15 20];

BER_values = zeros(size(SNR_range));
Error_values = zeros(size(SNR_range));

rx_constellations = cell(size(constellation_SNR));


%% =========================================================
%                     TRANSMITTER
% ==========================================================

% Module 1: Bit and QPSK symbol generation

[bits, symbols, X] = symbol_generation(N,Nsym);


% Module 2: OFDM modulation (IFFT)

tx_signal = ofdm_modulation(X,N,Nsym);


% Module 3: Cyclic prefix addition

tx_cp = cp_addtion(N,Nsym,Ncp,tx_signal);


%% =========================================================
%                  TRANSMITTED SIGNAL POWER
% ==========================================================

signal_power = mean(abs(tx_cp(:)).^2);


%% =========================================================
%                  BER VS SNR SIMULATION
% ==========================================================

for k = 1:length(SNR_range)

    % Current SNR

    current_SNR = SNR_range(k);


    % Calculate noise power

    noise_power_db = 10*log10(signal_power) - current_SNR;


    % Module 4: AWGN channel

    rx_signal = channel(tx_cp,noise_power_db);


    % Module 5: Cyclic prefix removal

    rx_no_cp = cp_removal(rx_signal,N,Nsym,Ncp);


    % Module 6: OFDM demodulation (FFT)

    rx_symbols = ofdm_demodulation(rx_no_cp,N,Nsym);


    % Module 7: QPSK demodulation

    rx_bits = qpsk_demodulation(rx_symbols);


    % Calculate bit errors

    bit_errors = sum(bits ~= rx_bits);


    % Calculate BER

    BER = bit_errors/length(bits);


    % Store BER results

    Error_values(k) = bit_errors;
    BER_values(k) = BER;


    % Display current results

    fprintf('SNR = %2d dB | Errors = %5d | BER = %.8e\n',...
        current_SNR,bit_errors,BER);


    % Store constellation ONLY at selected SNR values

    idx = find(constellation_SNR == current_SNR);

    if ~isempty(idx)

        rx_constellations{idx} = rx_symbols;

    end

end


%% =========================================================
%                  RECONSTRUCTION TEST
%                  (WITHOUT NOISE)
% ==========================================================

rx_no_cp_test = cp_removal(tx_cp,N,Nsym,Ncp);

Y_test = ofdm_demodulation(rx_no_cp_test,N,Nsym);

reconstruction_error = max(abs(X(:)-Y_test(:)));

fprintf('\n--- RECONSTRUCTION TEST ---\n');

fprintf('Reconstruction Error = %e\n',reconstruction_error);


%% =========================================================
%                  SYSTEM DIMENSIONS
% ==========================================================

fprintf('\n--- SYSTEM DIMENSIONS ---\n');

fprintf('Input bits:       %d x %d\n',size(bits));
fprintf('QPSK symbols:     %d x %d\n',size(symbols));
fprintf('Frequency matrix: %d x %d\n',size(X));
fprintf('OFDM signal:      %d x %d\n',size(tx_signal));
fprintf('Signal with CP:   %d x %d\n',size(tx_cp));
fprintf('Received signal:  %d x %d\n',size(rx_signal));
fprintf('After CP removal: %d x %d\n',size(rx_no_cp));
fprintf('After FFT:        %d x %d\n',size(rx_symbols));
fprintf('Received bits:    %d x %d\n',size(rx_bits));


%% =========================================================
%              TRANSMITTED QPSK CONSTELLATION
% ==========================================================

figure;

plot(real(X(:)),imag(X(:)),'.');

grid on;
axis equal;

xlabel('In-phase');
ylabel('Quadrature');

title('Transmitted QPSK Constellation');


%% =========================================================
%          RECEIVED CONSTELLATIONS AT SELECTED SNR
% ==========================================================

figure;

tiledlayout(2,3);

for k = 1:length(constellation_SNR)

    nexttile;

    plot(real(rx_constellations{k}(:)),...
         imag(rx_constellations{k}(:)),'.');

    grid on;
    axis equal;

    xlim([-2.5 2.5]);
    ylim([-2.5 2.5]);

    xlabel('In-phase');
    ylabel('Quadrature');

    title(sprintf('Received QPSK at %d dB',...
        constellation_SNR(k)));

end

sgtitle('Received QPSK Constellations at Selected SNRs');


%% =========================================================
%                     BER VS SNR PLOT
% ==========================================================

figure;

% Logarithmic plots cannot display zero BER

valid_indices = BER_values > 0;

semilogy(SNR_range(valid_indices),...
         BER_values(valid_indices),'o-b',...
         'LineWidth',1.5,...
         'MarkerSize',7);

grid on;

xlim([0 20]);
xticks(0:1:20);

xlabel('SNR (dB)');
ylabel('Bit Error Rate (BER)');

title('QPSK-OFDM Performance over AWGN Channel');

legend('Simulated BER','Location','southwest');


%% =========================================================
%                     FINAL BER TABLE
% ==========================================================

fprintf('\n--- BER VS SNR RESULTS ---\n');

fprintf('SNR (dB)       Bit Errors       BER\n');

for k = 1:length(SNR_range)

    fprintf('%5d          %6d          %.8e\n',...
        SNR_range(k),...
        Error_values(k),...
        BER_values(k));

end
