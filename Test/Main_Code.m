function [audio_signal, sample_rate] = audio_recorder()
    % AUDIO_RECORDER - Function to load and normalize the speech signal
    [file, path] = uigetfile('*.wav', 'D:\Semester_05\02-CE341L_Signal_and_System_Lab\Project');
    filename = fullfile(path, file);
    [audio_signal, sample_rate] = audioread(filename); % Read the audio file
    audio_signal = audio_signal / max(abs(audio_signal)); % Normalize the signal
end

% Main Script

% Step 1: Load the speech signal
[audio_signal, sample_rate] = audio_recorder();

% Step 2: Plot the time-domain signal
duration = length(audio_signal) / sample_rate; % Duration in seconds
time = linspace(0, duration, length(audio_signal));

figure;
subplot(2,1,1);
plot(time, audio_signal);
title('Speech Signal in Time Domain');
xlabel('Time (s)');
ylabel('Amplitude');

% Step 3: Apply FFT to the speech signal
N = length(audio_signal); % Total number of samples
fft_values = fft(audio_signal); % Perform FFT
frequencies = (0:N-1) * (sample_rate / N); % Frequency vector

% Only take the positive half of the spectrum
positive_frequencies = frequencies(1:N/2);
positive_fft = abs(fft_values(1:N/2));

% Step 4: Plot the frequency-domain signal
subplot(2,1,2);
plot(positive_frequencies, positive_fft);
title('Speech Signal in Frequency Domain');
xlabel('Frequency (Hz)');
ylabel('Magnitude');
xlim([0 sample_rate/2]); % Limit the x-axis to the Nyquist frequency
grid on;

% Step 5: Identify dominant frequencies
[~, peak_idx] = max(positive_fft); % Find the index of the dominant frequency
dominant_frequency = positive_frequencies(peak_idx);
fprintf('Dominant Frequency: %.2f Hz\n', dominant_frequency);
