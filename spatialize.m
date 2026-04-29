function X = spatialize(src, fs, d, doa, N)

c = 343;
t = (0:length(src)-1)'/fs;

X = zeros(length(src), N);

for n = 0:N-1
  tau = n*d*cos(doa)/c;   % delay to mic n
  X(:,n+1) = interp1(t, src, t - tau, "spline", 0);
end

end