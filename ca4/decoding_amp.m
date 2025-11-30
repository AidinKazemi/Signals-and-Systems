function decoded_message = decoding_amp(signal, speed, mapset)
fs = 100;
signal_len=length(signal);
num_patterns = power(2,speed);
t = 0:1/fs:1-1/fs;
pattern = 2 / fs * sin(2*pi*t);

decoded_values = [];
for i=1:fs:signal_len
    segment = signal(i:i+fs-1);
    corr_val = sum(segment .* pattern);
    for j= 1 / (2 * (num_patterns - 1)):1/(num_patterns - 1):1+1 / (2 * (num_patterns - 1))
        if j - 1/(num_patterns - 1) <= corr_val && corr_val <= j
            decoded_values = [decoded_values dec2bin((j - 1 / (2 * (num_patterns - 1))) * (num_patterns - 1), speed)];
        end
    end
end

message = [];
for i=1:5:fix(length(decoded_values) /5 ) * 5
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