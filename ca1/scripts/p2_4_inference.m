load p2.mat

[a,b] = p2_4(x,y);

disp(['a = ', num2str(a)]); % change the number to str
disp(['b = ', num2str(b)]);

%inference

a = 4.1;
b = 3.36;

%without noise

% "a" value is multiplied by all elements of vector "x", same as "b"
y = a * x + b;

[a,b] = p2_4(x,y);

disp(['a inference = ', num2str(a)]); % change the number to str
disp(['b inference = ', num2str(b)]);

%with noise

noise=0.1*randn(1,length(x)); % normal samples with std = 0.1 and len(x)

new_y = y + noise; 

[a,b] = p2_4(x,new_y);

disp(['a noisy = ', num2str(a)]); % change the number to str
disp(['b noisy = ', num2str(b)]);

plot(x,new_y,'.')
grid on

