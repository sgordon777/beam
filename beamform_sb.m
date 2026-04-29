% brief: beamforming in subband domain
%
function beamform_sb(num_sensors, sensor_spacing, a_steer, f_min, f_max, f_samples, a_min, a_max, angle_samples, fft_len)
sos = 343;
[x, fs] = audioread('/home/sgordon777/Music/speechbaby.wav');

[afb_st sfb_st] = filterbank(fft_len, fs)
M = length(x);
n_frames = floor(M / afb_st.hop);

y = zeros(M,1);

for i = 1:n_frames

  % analysis
  idx0 = (i-1)*afb_st.hop + 1;
  idx = idx0:(idx0 + afb_st.hop - 1);
  frm_x = x(idx,:);
  [X, afb_st] = afb(frm_x, afb_st);
  Y = zeros(afb_st.num_bins, 1);
  
  % frame processing
  for fi = 1:afb_st.num_bins
	f = (fi-1) * afb_st.binres;
  
    ti = pi/2;

      weights = beamweights(num_sensors, sensor_spacing, a_steer, f, sos);

      % w' * x
      Y(fi) = (weights' * X(fi,:).');
  end

  % synthesis
  [yblk, sfb_st] = sfb(Y, sfb_st);
  y(idx) = yblk;
end

audiowrite('y_out.wav', y, fs);
