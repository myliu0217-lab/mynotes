% 1x2 有源阵列：两个电极交替选通，观察复用波形及 FFT。
% 运行方式：在 MATLAB 中运行本脚本。无需额外工具箱。
clear; close all; clc;
rng(1216, 'twister');                 % 固定随机种子，便于重复结果

%% 参数：可以在这里修改信号、噪声和扫描速度
fs_mux = 20e3;                       % 复用输出的采样率 / 每秒总时隙数 (Hz)
T = 1;                              % 总记录时长 (s)
fs_ch = fs_mux / 2;                  % 每个电极的有效采样率 (Hz)
f1 = 83;  f2 = 227;                 % 两个电极输入正弦波的频率 (Hz)
A1 = 120e-6;  A2 = 70e-6;           % 输入正弦波峰值 (V)
phi1 = 0;  phi2 = pi/4;             % 初相位 (rad)
sigma_in1 = 15e-6;                  % 电极 1 输入白噪声 RMS (V)
sigma_in2 = 20e-6;                  % 电极 2 输入白噪声 RMS (V)
sigma_out = 6e-6;                   % 复用后输出端白噪声 RMS (V)
uV = 1e-6;

assert(mod(fs_mux*T, 2) == 0, '总采样点数必须是偶数。');
N = round(fs_mux*T);
t = (0:N-1) / fs_mux;

%% 两路连续输入：各自的正弦波 + 各自的输入白噪声
v1 = A1*sin(2*pi*f1*t + phi1) + sigma_in1*randn(1, N);
v2 = A2*sin(2*pi*f2*t + phi2) + sigma_in2*randn(1, N);

%% 交替选通：奇数时隙接电极 1，偶数时隙接电极 2
sel1 = mod(0:N-1, 2) == 0;
sel2 = ~sel1;
y_mux = zeros(1, N);
y_mux(sel1) = v1(sel1);
y_mux(sel2) = v2(sel2);
y_mux = y_mux + sigma_out*randn(1, N);  % 输出端再叠加白噪声

% 根据已知的选通信号解复用；电极 2 的采样时刻比电极 1 晚一个时隙。
y1 = y_mux(sel1);  t1 = t(sel1);
y2 = y_mux(sel2);  t2 = t(sel2);

%% 时域图
fig_time = figure('Color', 'w', 'Name', '1x2 multiplexing: time domain');
show = t <= 0.03;
subplot(3,1,1);
plot(t(show)*1e3, v1(show)/uV, 'b', ...
     t(show)*1e3, v2(show)/uV, 'r');
grid on; xlim([0 30]); ylabel('Input (\muV)');
legend('Electrode 1', 'Electrode 2', 'Location', 'best');
title('Two noisy electrode inputs');

subplot(3,1,2);
plot(t(show)*1e3, y_mux(show)/uV, 'k');
grid on; xlim([0 30]); ylabel('MUX output (\muV)');
title('Alternating samples, including output noise');

subplot(3,1,3);
zoom1 = sel1 & t <= 0.002;
zoom2 = sel2 & t <= 0.002;
plot(t(zoom1)*1e3, y_mux(zoom1)/uV, 'bo-', ...
     t(zoom2)*1e3, y_mux(zoom2)/uV, 'rs-');
grid on; xlim([0 2]); xlabel('Time (ms)'); ylabel('MUX output (\muV)');
legend('Electrode 1 slots', 'Electrode 2 slots', 'Location', 'best');

%% 单边幅度谱：原始复用流按 fs_mux 计算；解复用后按 fs_ch 计算
[f_mux, S_mux] = single_sided_fft(y_mux, fs_mux);
[f_ch, S_1] = single_sided_fft(y1, fs_ch);
[~, S_2] = single_sided_fft(y2, fs_ch);

fig_fft = figure('Color', 'w', 'Name', '1x2 multiplexing: FFT');
subplot(3,1,1);
plot(f_mux, S_mux/uV, 'k');
grid on; xlim([0 1000]); ylabel('Amplitude (\muV)');
title('Raw MUX FFT: signal band');

subplot(3,1,2);
plot(f_mux, S_mux/uV, 'k');
grid on; xlim([0 fs_mux/2]); ylabel('Amplitude (\muV)');
title('Raw MUX FFT: full Nyquist band, including switching images');

subplot(3,1,3);
plot(f_ch, S_1/uV, 'b', f_ch, S_2/uV, 'r');
grid on; xlim([0 1000]); xlabel('Frequency (Hz)');
ylabel('Amplitude (\muV)');
legend('Demux electrode 1', 'Demux electrode 2', 'Location', 'best');
title('Per-electrode FFT after demultiplexing');

% 将图片保存到脚本所在文件夹，便于插入组会材料。
out_dir = fileparts(mfilename('fullpath'));
exportgraphics(fig_time, fullfile(out_dir, 'mux_1x2_time.png'), 'Resolution', 180);
exportgraphics(fig_fft, fullfile(out_dir, 'mux_1x2_fft.png'), 'Resolution', 180);

fprintf('MUX: %.0f samples/s; per electrode: %.0f samples/s; duration: %.1f s.\n', ...
        fs_mux, fs_ch, T);
fprintf('Expected electrode peaks: %.0f Hz and %.0f Hz.\n', f1, f2);
fprintf('The raw MUX FFT also contains switching images near %.0f Hz.\n', fs_mux/2);

function [f, A] = single_sided_fft(x, fs)
    % 去均值后计算单边幅度谱；正弦波峰值约等于谱峰高度。
    x = x(:).';
    n = numel(x);
    X = fft(x - mean(x));
    A = abs(X(1:n/2+1)) / n;
    A(2:end-1) = 2*A(2:end-1);
    f = (0:n/2)*fs/n;
end
