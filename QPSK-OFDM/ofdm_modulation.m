function tx_signal=ofdm_modulation(X,N,Nsym)
    tx_signal=zeros(N,Nsym);
    for i=1:Nsym
        tx_signal(:,i)=ifft(X(:,i),N);
    end
end