% brief: get quadrature beamformer weights
%

function weights = beamweights(num_sensors, sensor_spacing, a_steer, freq_hz, sos)
  phi_steer  = 2*pi*freq_hz*sensor_spacing*cos(a_steer) / sos;

  if (0)
    % broadside
    %weights = ones(num_sensors, 1) / num_sensors;
  elseif (0)
    % broadside weighted
    %win = hamming(num_sensors);
    %weights = win(:) / sum(win);

  elseif (0)
    % steered
    weights = zeros(num_sensors, 1);
    for n = 0:num_sensors-1
      weights(n+1) = exp(-j*n*phi_steer) / num_sensors;
    end

  elseif (0)
  
    % steered+weighted
    %weights = ones(num_sensors, 1) / num_sensors;
    %win = hamming(num_sensors);
    %for n = 0:num_sensors-1
    %  weights(n+1) = win(n+1) * exp(-1j*n*phi_steer);
    %end
    %weights = weights / sum(win);

  elseif (1)
    % place a null
    theta_null = 0.777;
    phi_null = 2*pi*freq_hz*sensor_spacing*cos(theta_null) / sos;
    a_steer = zeros(num_sensors, 1);
    a_null  = zeros(num_sensors, 1);
    for n = 0:(num_sensors-1)
      a_steer(n+1) = exp(-1j*n*phi_steer);
      a_null(n+1)  = exp(-1j*n*phi_null);
    end
    C = [a_steer, a_null];   % N x 2
    b = [1; 0];              % desired responses
    % Minimum-norm weights satisfying C' * weights = b
    weights = C * ((C' * C) \ b);

  end
end
