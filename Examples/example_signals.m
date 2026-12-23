% EXAMPLE_SIGNALS Demonstrate the toolkit operations.
n = -3:4;
x = [1 0 2 4 4 3 2 1];

figure('Name','Original discrete-time signal');
stem(n,x,'filled'); grid on;
xlabel('n'); ylabel('x[n]'); title('Original signal');

[nRight, xRight] = shift_scale(n,x,5,4,'right');
figure('Name','Right shift and scale');
stem(nRight,xRight,'r','filled'); grid on;
xlabel('n'); ylabel('y[n]'); title('y[n] = 4x[n-5]');

[nPeriodic, xPeriodic] = periodic_extension(n,x,-10:17);
figure('Name','Periodic extension');
stem(nPeriodic,xPeriodic,'filled'); grid on;
xlabel('n'); ylabel('x_p[n]'); title('Periodic extension, N=8');
