
hop = fft_len/2;
num_bins = fft_len/2 + 1;
fs2 = fs/2;
binres = fs2 / (num_bins - 1);
afb_st.fft_len = fft_len;
afb_st.hop = hop;
afb_st.win = hann_local(fft_len);
sfb_st = afb_st;
