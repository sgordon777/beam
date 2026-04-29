fft_len = 256;

% load file
[x, fs] = audioread('/home/sgordon777/Music/ok.wav');

% init filterbank
[afb_st sfb_st] = filterbank(fft_len, fs);

M = length(x);
n_frames = floor(M / afb_st.hop);
y = zeros(M,1);


for i = 1:n_frames

  % analysis fb
  idx0 = (i-1)*afb_st.hop + 1;
  idx = idx0:(idx0 + afb_st.hop - 1);
  frm_x = x(idx);
  
  [X, afb_st] = afb(frm_x, afb_st);

  % processing (passthru)
  Y = X(:,1);

  % synthesis filterbank
  [yblk, sfb_st] = sfb(Y, sfb_st);
  y(idx) = yblk;

end

audiowrite('y_out.wav', y, fs);
