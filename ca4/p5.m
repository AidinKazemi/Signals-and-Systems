data = randn(3000, 1);
figure;
histogram(data, 'Normalization', 'pdf');
hold on;
fprintf("Mean: %f\n",mean(data));
fprintf("Variance: %f\n", var(data));
title('Histogram');
x = linspace(min(data), max(data), 3000);
y = normpdf(x, 0, 1);
plot(x, y, 'r-', 'LineWidth', 2);
grid on;

