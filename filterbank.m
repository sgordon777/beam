function [afb_st sfb_st] = filterbank(fft_len, fs)

afb_st.fs2 = fs/2;
afb_st.fft_len = fft_len;
afb_st.hop = fft_len/2;
afb_st.num_bins = afb_st.hop + 1;
afb_st.binres = afb_st.fs2 / (afb_st.num_bins - 1);
afb_st.win = hann_local(fft_len);

sfb_st = afb_st;

end
