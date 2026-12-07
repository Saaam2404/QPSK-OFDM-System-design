function rx_signal=channel(tx_cp,noise_power_db)
    noise_power=10^(noise_power_db/10);
    noise = sqrt(noise_power/2) *(randn(size(tx_cp)) + 1i*randn(size(tx_cp)));
    rx_signal=tx_cp+noise;
end