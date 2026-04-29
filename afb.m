% brief: analysis filterbank
%

function [S, st] = afb(xin, st)

  % xin: hop × mics
  % S: freq_bins × mics

  fft_len = st.fft_len;
  hop = st.hop;
  win = st.win;

  if rows(xin) != hop
    error("afb: input block must be hop samples");
  end

  [~, num_mics] = size(xin);

  if !isfield(st, "hist")
    st.hist = zeros(fft_len-hop, num_mics);
  end

  frame = [st.hist; xin];        % fft_len × mics
  st.hist = frame(hop+1:end, :); % save newest fft_len-hop samples

  num_bins = fft_len/2 + 1;
  S = zeros(num_bins, num_mics);

  for m = 1:num_mics
    xw = frame(:,m) .* win;
    Xf = fft(xw, fft_len);
    S(:,m) = Xf(1:num_bins);
  end

end