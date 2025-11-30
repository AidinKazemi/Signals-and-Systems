function coded_signal = coding_amp(message, speed, mapset)
    fs = 100;
    message_len=length(message);
    message_bin=cell(1,message_len);
    for i=1:message_len
        ch=message(i);
        index=strcmp(ch,mapset(1,:));
        message_bin{i}=mapset{2,index};
    end
    binarymessage=cell2mat(message_bin);
    binarymessage_len=length(binarymessage);
    parts = binarymessage_len / speed;
    
    t = 0:1/fs:parts-1/fs;
    x = [];

    dec_values = zeros(1, parts);
    for i=1:speed:binarymessage_len
        temp = fix((i-1) / speed);
        dec_values(temp + 1) = bin2dec(num2str(binarymessage(i:i+speed-1)));
        tt = temp:1/fs:temp+1-1/fs;
        xt = dec_values(temp + 1)/(power(2,speed) - 1) * sin(2*pi*tt);
        x= [x xt];
    end
    coded_signal = x;
    % disp(dec_values);
    % figure;
    % plot(t, x);
    % title('Generated Signal');
    % xlabel('Time (s)');
    % ylabel('Amplitude');
    % grid on;
end