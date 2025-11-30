function decoded_message = decoding_freq(signal, speed, mapset)
    fs = 100;
    ts = 1/fs;
    T = 1;
    N = T/ts;

    frequency=cell(1,5);
    frequency{1,1}=[12,37];
    frequency{1,2}=[5,16,27,38];
    frequency{1,3}=[4,10,16,22,28,34,40,46];
    frequency{1,4}=[2,5,8,11,14,17,20,23,26,29,32,35,38,41,44,47];
    frequency{1,5}=[1,2,4,5,7,8,10,11,13,14,16,17,19,20,22,23,25,26,28,29,31,32,34,35,37,38,40,41,43,44,46,47];

    f = cell2mat(frequency(speed));

    signal_len=length(signal);

    decoded_values = [];
    for i=1:fs:signal_len
        segment = signal(i:i+fs-1);
        segment_fourier=fftshift(fft(segment));
        segment_fourier_=abs(segment_fourier/max(abs(segment_fourier)));
        f_vals = [];
        for j= 1:length(f)
            f_vals = [f_vals segment_fourier_(fs/2*fs/N-f(j)*fs/N+1)];
        end
        [max_v max_i] = max(f_vals);
        decoded_values = [decoded_values dec2bin(max_i - 1, speed)];
    end

    % disp(decoded_values);

    message = [];
    for i=1:5:fix(length(decoded_values) /5)*5
        characterbin=zeros(1,5);
        for cont=1:5
            characterbin(cont)=str2double(decoded_values(i+ cont-1));
        end
        num=sum(characterbin.*(2.^(4:-1:0)))+1;
        message=[message, mapset(1, num)];
    end
    % disp(message);

    decoded_message = strjoin(message, '');
end