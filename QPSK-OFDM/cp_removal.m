function rx_no_cp=cp_removal(rx_signal,N,Nsym,Ncp)
    rx_no_cp=zeros(N,Nsym);
    for i=1:Nsym
        rx_no_cp(:,i)=rx_signal(Ncp+1:N+Ncp,i);
    end
end