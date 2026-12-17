function fuzzyEn = fuzzyEntropy(signal, m, r, n)
% signal : 1D EEG signal (1 x N)
% m      : embedding dimension (e.g., 2)
% r      : tolerance (e.g., 0.2 * std)
% n      : fuzzy power (e.g., 2)

    N = length(signal);
    r = r * std(signal);  % adjust r relative to signal variability
    
    % Create m and m+1 templates
    phi_m = 0;
    phi_m1 = 0;
    
    for i = 1:(N - m)
        temp1 = signal(i:i+m-1);
        count_m = 0;
        count_m1 = 0;
        for j = 1:(N - m)
            if i == j, continue; end
            temp2 = signal(j:j+m-1);
            d = max(abs(temp1 - temp2));
            count_m = count_m + exp(-(d^n) / r);

            % For m+1
            if (i <= N - m - 1) && (j <= N - m - 1)
                temp1p = signal(i:i+m);
                temp2p = signal(j:j+m);
                d1 = max(abs(temp1p - temp2p));
                count_m1 = count_m1 + exp(-(d1^n) / r);
            end
        end
        phi_m = phi_m + count_m;
        phi_m1 = phi_m1 + count_m1;
    end

    % Avoid division by zero
    if phi_m == 0 || phi_m1 == 0
        fuzzyEn = NaN;
    else
        fuzzyEn = log(phi_m / phi_m1);
    end
end
