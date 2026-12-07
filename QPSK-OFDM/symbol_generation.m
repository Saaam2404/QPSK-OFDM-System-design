
function [bit_gen, qpsk_symbols, X]=symbol_generation(N, Nsym)

    M=4; %modulation index
    
    bit_gen=randi([0,1],N*Nsym*log2(M),1);
    
    bit_pairs=reshape(bit_gen,2,[]);
    
    qpsk_symbols=((1-2*bit_pairs(1,:)) + (1i*(1-2*bit_pairs(2,:))))/sqrt(2);
    
    X=reshape(qpsk_symbols,N,Nsym);
    
    figure;
    plot(real(qpsk_symbols(1:1000)), ...
         imag(qpsk_symbols(1:1000)), '.');
    
    grid on;
    axis equal;
    xlabel('In-phase');
    ylabel('Quadrature');
    title('Transmitted QPSK Constellation');


end
