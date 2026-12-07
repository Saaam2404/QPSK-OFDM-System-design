function rx_symbols=ofdm_demodulation(rx_no_cp,N,Nsym)
    rx_symbols=zeros(N,Nsym);
    for i=1:Nsym
        rx_symbols(:,i)=fft(rx_no_cp(:,i),N);
    end
end