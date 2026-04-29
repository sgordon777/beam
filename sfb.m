% brief: synthesis filterbank
%

function [yout, st] = sfb(Y, st)

  % Y: freq_bins × 1
  % yout: hop × 1

  fft_len = st.fft_len;
  hop = st.hop;
  win = st.win;

  num_bins = fft_len/2 + 1;

  if rows(Y) != num_bins
    error("sfb: wrong number of frequency bins");
  end

  if !isfield(st, "ola")
    st.ola = zeros(fft_len, 1);
    st.wsum = zeros(fft_len, 1);
  end

  Xfull = zeros(fft_len, 1);
  Xfull(1:num_bins) = Y;
  Xfull(num_bins+1:end) = conj(Y(end-1:-1:2));

  frame = real(ifft(Xfull, fft_len));

  st.ola += frame .* win;
  st.wsum += win.^2;

  yout = st.ola(1:hop);
  norm = st.wsum(1:hop);

  nz = norm > 1e-12;
  yout(nz) = yout(nz) ./ norm(nz);

  % shift overlap buffer
  st.ola = [st.ola(hop+1:end); zeros(hop,1)];
  st.wsum = [st.wsum(hop+1:end); zeros(hop,1)];

end