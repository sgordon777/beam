% brief: show beamforming gains in a scenario
%

function B = beamsim(num_sensors, sensor_spacing, a_steer, f_min, f_max, f_samples, a_min, a_max, angle_samples, vis)

sos = 343;

theta = linspace(a_min, a_max, angle_samples);
freqs = linspace(f_min, f_max, f_samples);

B = zeros(f_samples, angle_samples);

for fi = 1:f_samples
  f = freqs(fi);

  weights = beamweights(num_sensors, sensor_spacing, a_steer, f, sos);

  for ti = 1:angle_samples
    % x
    x = steering_vec(num_sensors, sensor_spacing, theta(ti), f, sos);
    
    % w' * x
    B(fi, ti) = abs(weights' * x);

  end
end

% Average across frequency (better than sum)
B_avg = mean(B, 1);   % average over rows → result is 1 x angle_samples

% Convert to dB
B_avg_dB = 20*log10(B_avg + 1e-12);

if (vis == 0)

	figure

	% Plot
	plot(theta * 180/pi, B_avg_dB);
	grid on;
	xlabel("Angle (deg)");
	ylabel("dB");
	title("Broadband Beam Pattern");
	%ylim([-40 0]);
elseif (vis == 2)

	figure 

	% Convert to dB
	B_dB = 20*log10(B + 1e-12);

	% Plot
	surf(theta * 180/pi, freqs, B_dB);
	zlim([-40 0]);

	axis xy;
	colorbar;

	xlabel("Angle (deg)");
	ylabel("Frequency (Hz)");
	title("Beam Pattern (dB)");
end

end
