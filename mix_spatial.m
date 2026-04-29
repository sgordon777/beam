% create input vector: orientation: endfire, mics=8, spacing=0.1m
[sa, fs] = audioread('/home/sgordon777/Music/speech_5s_16k.wav');
[sb, fs] = audioread('/home/sgordon777/Music/babycry_5s_16k.wav');
nmic = 4;

M = min(length(sa), length(sb));
rand_angles = 33;

a = 1.0*spatialize(sa, fs, 0.10, 0, nmic);
a += 0.1*spatialize(sb, fs, 0.10, 0.777, nmic);

for i=1:rand_angles
	nz = rand(M, 1) - 0.5;
	a += 0.1*spatialize(nz/rand_angles, fs, 0.10, 2*pi*rand(1), nmic);
end

audiowrite('/home/sgordon777/Music/speechbaby.wav', a, fs);
