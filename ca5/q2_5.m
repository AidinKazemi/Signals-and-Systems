for speed = 1:4:5
    no_noisy_signal = coding_freq('signal', speed, Mapset);
    
    noise_amp = 0.01;
    noisy_signal = no_noisy_signal + noise_amp * randn(size(no_noisy_signal));
    message = decoding_freq(noisy_signal, speed, Mapset);
    fprintf("speed = %d\n",speed);
    disp(message);
end
