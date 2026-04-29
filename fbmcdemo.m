fft_len = 256;
hop = fft_len/2;

[src, fs] = audioread('/home/sgordon777/Music/ok.wav');

X = src(:,1);   % mono for now

M = length(X);
n_frames = floor(M / hop);

% init states
clear afb_st sfb_st
afb_st.fft_len = fft_len;
afb_st.hop = hop;
afb_st.win = hann_local(fft_len);

sfb_st = afb_st;

y = zeros(M,1);

for i = 1:n_frames

  idx0 = (i-1)*hop + 1;
  idx = idx0:(idx0 + hop - 1);

  xin = X(idx);   % THIS is what you feed

  [S, afb_st] = afb(xin, afb_st);

  % pass-through
  Y = S(:,1);

  [yblk, sfb_st] = sfb(Y, sfb_st);

  y(idx) = yblk;
  i

end

audiowrite('y_out.wav', y, fs);
