clear
clc
clearvars
close all

alphabet = 'a':'z';
additionalChars = [' ', '.', ',', '!', '"', ';'];
chars = [alphabet, additionalChars];

Mapset = cell(2,32);
for i = 1:32
    Mapset{1, i} = chars(i);
    Mapset{2, i} = dec2bin(i-1, 5);
end

% Initialize the parameters
speed_values = 1:4:5;
noise_amps = 0.01:0.1:3;

for speed = speed_values
    % Create a figure for each speed
    figure;
    hold on;
    title(['Speed = ', num2str(speed)]);
    xlabel('Noise Amplitude');
    ylabel('Error (0 = Correct, 1 = Incorrect)');
    
    % To store first error values
    first_error_at = NaN;
    
    % Loop through each noise amplitude
    for noise_amp = noise_amps
        % Get the no-noisy encoded signal
        no_noisy_signal = coding_freq('signal', speed, Mapset);

        % Add noise to the signal
        noisy_signal = no_noisy_signal + noise_amp * randn(size(no_noisy_signal));
        
        % Decode the noisy signal
        message = decoding_freq(noisy_signal, speed, Mapset);

        % Check if the decoded message is equal to the original no-noisy signal
        if isequal(message, 'signal')
            error_indicator = 0;  % No error (message matches the original)
        else
            error_indicator = 1;  % Error (message doesn't match the original)
            
            % Record the first error amplitude (if not already recorded)
            if isnan(first_error_at)
                first_error_at = noise_amp;
            end
        end
        
        % Plot the error indicator (0 for correct, 1 for error)
        plot(noise_amp, error_indicator, 'ro');
    end
    
    % Display the first noise amplitude where decoding gets wrong
    if ~isnan(first_error_at)
        disp(['First error detected at noise amplitude ', num2str(first_error_at), ' for speed ', num2str(speed)]);
    else
        disp(['No errors detected for speed ', num2str(speed)]);
    end
end
