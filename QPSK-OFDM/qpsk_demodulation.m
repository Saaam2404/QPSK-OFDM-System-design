function received_bits=qpsk_demodulation(rx_symbols)
    rx_symbols=rx_symbols(:);
    bit_I=real(rx_symbols) < 0;
    bit_Q=imag(rx_symbols) < 0;
    received_bits=zeros(2*length(rx_symbols),1);
    received_bits(1:2:end)=bit_I;
    received_bits(2:2:end)=bit_Q;
end