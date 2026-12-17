%% Sample Entropy Function
% signal : 1D EEG signal
% m      : embedding dimension (default 2)
% r      : tolerance (default 0.2 * std(signal))

function SampEn = SampleEntropy(signal, m, r)
    if nargin < 2, m = 2; end
    if nargin < 3, r = 0.2 * std(signal); end
    
    signal = signal(:)';
    N = length(signal);

    % Count matches for m
    B = 0; A = 0;
    for i = 1:(N-m)
        template = signal(i:i+m-1);
        for j = i+1:(N-m)
            comp = signal(j:j+m-1);
            if max(abs(template - comp)) < r
                B = B + 1;
                if abs(signal(i+m) - signal(j+m)) < r
                    A = A + 1;
                end
            end
        end
    end
    
    % SampEn formula
    if B == 0
        SampEn = Inf; % undefined
    else
        SampEn = -log(A / B);
    end
end
