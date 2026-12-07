function tx_cp=cp_addtion(N,Nsym,Ncp,tx_signal)
    tx_cp=zeros(N+Ncp,Nsym);
    for i=1:Nsym
        tx_cp(:,i)=[tx_signal(N-Ncp+1:N,i);tx_signal(:,i)];
    end
end