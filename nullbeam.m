c = 343;
f = 10000;
d = 0.010;
N = 2;

theta_steer = pi/2;   % broadside
theta_null  = 0;      % endfire

phi_steer = 2*pi*f*d*cos(theta_steer)/c;
phi_null  = 2*pi*f*d*cos(theta_null)/c;

a_steer = zeros(N,1);
a_null  = zeros(N,1);

for n = 0:N-1
  a_steer(n+1) = exp(-1j*n*phi_steer);
  a_null(n+1)  = exp(-1j*n*phi_null);
end

C = [a_steer, a_null];

b = [1; 0];

w = C * ((C' * C) \ b)