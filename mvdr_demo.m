% brief: mvdr demo
%

  rand("state", 1);

  c = 343;
  f = 10000;
  d = 0.010;
  N = 8;
  M = 2000;   % number of snapshots

  theta_look = pi/2;   % broadside, using your cos convention
  theta_int  = 0;      % endfire interferer

  a_look = steering_vec(N, d, theta_look, f, c);
  a_int  = steering_vec(N, d, theta_int,  f, c);

  % Complex narrowband snapshots
  %s_look = 1.0 * exp(1j * 2*pi*rand(1, M));
  %s_int  = 5.0 * exp(1j * 2*pi*rand(1, M));
  %noise = 0.1 * (randn(N, M) + 1j*randn(N, M));
  % Sensor data: N sensors x M snapshots
  %X = a_look*s_look + a_int*s_int + noise;
  % Covariance matrix
  %R = (X * X') / M;

  P_look = 1.0;
  P_int  = 25.0;
  P_noise = 0.01;
  R = P_look * (a_look * a_look') + ...
    P_int  * (a_int  * a_int')  + ...
    P_noise * eye(N);


  % Diagonal loading
  R = R + 1e-3 * trace(R)/N * eye(N);

  % MVDR weights
  Ra = R \ a_look;
  w = Ra / (a_look' * Ra);

  % Scan response
  theta = linspace(0, pi, 1000);
  B = zeros(size(theta));

  for i = 1:length(theta)
    a = steering_vec(N, d, theta(i), f, c);
    B(i) = abs(w' * a);
  end

  plot(theta*180/pi, 20*log10(B + 1e-12));
  grid on;
  xlabel("Angle (deg)");
  ylabel("Response (dB)");
  title("Narrowband MVDR Response");
  ylim([-80 10]);

  % sanity checks
  printf("Response at look angle: %f dB\n", ...
         20*log10(abs(w' * a_look) + 1e-12));

  printf("Response at interferer angle: %f dB\n", ...
         20*log10(abs(w' * a_int) + 1e-12));



