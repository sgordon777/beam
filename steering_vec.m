function a = steering_vec(N, d, theta, f, c)

  phi = 2*pi*f*d*cos(theta)/c;

  a = zeros(N,1);
  for n = 0:N-1
    a(n+1) = exp(-1j*n*phi);
  end

end