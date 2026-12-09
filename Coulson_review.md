# Coulson et al. 3,072 通道多路复用薄膜 μECoG 阵列：审稿意见

1. 文中第 1 页第 13–22 行，作者将 3,072 电极记录与三个月慢性稳定性并列报告，但前者来自大鼠急性实验，后者来自小鼠植入 1,024 电极阵列的慢性实验，容易使读者误以为 3,072 电极阵列也已完成慢性验证。请在摘要中分别注明器件规格、动物种类和验证时长，并在第 25 页表 1（第 879–880 行）明确标出完成慢性验证的阵列规模。

2. 文中第 2 页第 57–70 行，作者称此前尚无通过高良率工业流程制造的柔性多路复用器件，但已列入参考文献的 [Xie et al.](https://doi.org/10.1016/j.scib.2025.11.030) [28] 报告了工业规模产线、4,096 个电极及 44 sites/mm²；[Jung et al.](https://doi.org/10.1038/s41928-025-01509-9) [27] 有 65,536 个可寻址位点，最多可同时读出 1,024 个；[Fan et al.](https://www.nature.com/articles/s44385-026-00103-8) [16] 报告了 5,376 通道集成系统。本文 200 μm 的电极间距对应 25 sites/mm²（第 4 页第 118–125 行）。请在创新性论述中明确比较这些工作，说明本研究的实际优势，并限定“首次”这一表述的适用范围。

3. 文中第 3 页第 71–74 行，作者以既有阵列在不同频带测得的噪声支持本工作的“低噪声”创新性，并在第 4 页第 149–150 行、第 7 页第 236–245 行分别报告 TFT 热噪声和 NI/Intan 系统噪声，但这些结果的采样模式和噪声积分频带并不一致。第 19 页第 644–653 行仅说明在接地 PBS 中对逐电极时间序列去趋势并积分 PSD，未说明测量时 TFT 是持续导通还是动态扫描，也未报告 62.5 kS/s 原始读出线信号的噪声水平、解复用方法及带外噪声的混叠影响。请详细说明噪声测试流程，分别报告原始读出线信号与解复用后逐电极信号的噪声，并说明动态扫描是否引入额外噪声。请在同一阵列、相同接地条件和统一的 10–200 Hz 频带下比较 NI 与 Intan，并按相同频带与相关文献比较。NI 的积分噪声从 1–975 Hz 的 64.2 ± 24.6 μV rms 降至 10–975 Hz 的 22 ± 11.7 μV rms；请单独报告 1–10 Hz 噪声，说明该频带对慢皮层电位记录的影响，并解释选择 10 Hz 下限的依据。

4. 文中第 3 页第 98–103 行，作者以 Londoño-Ramírez et al. [22] 关于 a-IGZO 的无细胞毒性结果支持本文材料安全性，请补充完成器件的细胞毒性与植入组织反应实验。

5. 文中第 3 页第 100–105 行，作者以另一种薄膜微处理器的 81% 功能良率支持工艺成熟，但其版图面积、器件数量和合格标准与本文阵列不同；第 4 页第 139–143 行又报告 ACF 键合后全功能阵列良率仅为 61%，并将栅氧化层击穿归因于键合时的静电放电。请分别给出 1,024 和 3,072 电极阵列在键合前后的全功能良率，解释良率下降的原因，并说明 61% 的全功能良率如何支持规模化制造的结论。

6. 文中第 4 页第 135–137 行，作者以 9 μm 聚酰亚胺基底说明器件贴合性，但表 1 报告的完成器件厚度约 11 μm，并未给出大面积阵列的实测弯曲刚度和贴合程度。请提供总厚度截面、最小弯曲半径，并补充弯曲前后电性能比较的实验。

7. 文中第 4 页第 144–150 行，作者报告 TFT 关态电流约 28.8 pA，并据此得到 −98.9 dB 串扰，请解释该数据与后文干态 −27.7 dB、琼脂 −25 至 −29 dB 的实测结果的区别，并解释串扰水平不同的原因。

8. 文中第 4 页第 156–160 行，作者报告阵列在 60 °C、持续偏置浸泡后电极—TFT 阻抗升高，但未说明这种变化对记录质量的影响。请向新阵列和老化阵列施加相同的低幅度标准信号，比较不同频率下的记录幅度、相位、噪声及失效电极比例，并给出判定电极失效的阻抗阈值。

9. 文中第 5 页第 174–181 行，作者称采样时钟相对于 TFT 选通沿留有稳定延迟，但没有给出切换毛刺的幅度、持续时间、ADC 取样孔径或延迟裕量。请展示高速原始波形和不同延迟下的误差，说明是否在稳定段取样、丢弃或平均切换后的数据。

10. 文中第 5 页第 188–190 行，作者将干态串扰指向补充图 2，并在第 6 页第 192–194 行将双区琼脂模型指向补充图 3；但补充图 2 实际展示双凝胶装置，补充图 3 才展示干态串扰（补充材料第 40–53 行）。请核对并更正图号。

11. 文中第 6 页第 210–229 行，作者认为 Ir 电极主要通过电容而非电荷转移耦合，因此自带串联隔直功能，但未解释电极开路电位、有限法拉第漏电及读出输入偏置电流怎样共同决定实际直流偏移。请补充包含电荷转移电阻、双电层/CPE、溶液电阻、TFT 导通电阻和输入阻抗的电路模型，并给出对直流偏移和低频增益的可检验预测。

12. 文中第 6 页第 217–235 行，作者将低直流偏置归因于 Ir 电极，却未在电极面积、TFT、走线和封装一致的条件下与 Au、Pt 等常用材料比较。请制作几何尺寸一致的 Au、Pt 和 Ir 阵列，比较 CV、EIS、开路电位、切换时的偏置、噪声、信号增益和老化漂移，以验证材料选择的作用。请同时与 Jung et al. [27] 的 TiN 电容性界面、Chiang et al. [18] 通过电极表面绝缘层实现的电容耦合方案进行对比，说明本文 Ir 界面的具体优势。

13. 文中第 6 页第 222–230 行，作者以循环伏安曲线没有明显氧化还原峰、极低频 EIS 没有电阻平台为依据，认为电极界面“无电荷转移”，但这一推断的适用范围尚不明确。请解释两项测试分别能排除哪些电荷转移过程，并说明该结论是否仅适用于所测电位范围、频率范围和检测灵敏度。

14. 文中第 6 页第 222–230 行，作者将电极—TFT 阻抗模型指向补充图 4，但该模型实际位于补充图 5；第 8 页第 288–296 行又将 256 电极高速子集实验指向补充图 5，实际应为补充图 4（补充材料第 71–74 行）。请核对并更正两处图号。

15. 文中第 6 页第 230–235 行，作者报告 NI DAQ 和 Intan 测得的读出线内直流偏置跨度为 2.29 ± 1.12 mV，但第 19 页第 635–643 行的方法先从每条线上 32 个电极的偏置中减去该线均值。这一处理不能证明整条线的绝对输入偏置都落在 Intan 的 ±5 mV 范围内。请报告去均值前各读出线的偏置极值和饱和通道比例，并说明前端高通设置对直流偏置测量的影响。

16. 文中第 7 页第 254–258 行，图 2 图注将 CV 和 EIS 两个面板均标为“(c)”，随后跳到“(e)”，且写有“with lo input range of ± 5mV”。请将第二个“(c)”改为“(d)”、修正“lo”，并统一单位前空格及子图标号。

17. 文中第 8 页第 270–280 行，作者用 C2 胡须偏转展示 S1/S2 诱发反应，但未说明为何选择 C2 作为代表。请说明 C2 的选择依据，并报告其他受刺激胡须的响应是否具有相同的空间分布和信噪比。

18. 文中第 10 页第 328–365 行，作者将 Intan 头端接入描述为简便方案。第 18 页第 594–603 行的方法已说明，Pico 经移位寄存器与电平转换器产生 TFT 所需的选通信号，并利用 Open Ephys 的采样时钟同步复用；但尚未给出 −0.6/+2 V 电平对应的供电轨来源、实际选通边沿与 ADC 取样时刻的关系及异常切换时的保护措施。请补充完整的供电与共地方案、时序图、同步误差和输入级/TFT 的限流或过压保护测试。

19. 文中第 10 页第 340–348 行，作者认为 Ir 界面的等效电容与 Intan 的 12 pF 输入电容不存在失配，但所举的 1 nF（10 kHz）和 200 nF（0.1 mHz）并非所称 0.1–1,000 Hz 相关频带内的端点数值，且常相位元件的等效电容随频率变化。请定义何种电容比或信号衰减程度构成“失配”，并给出相关记录频带内的界面阻抗、信号增益和相位数据，说明 Ir 界面为何满足该条件。

20. 文中第 10 页第 349–365 行，作者依据 Intan 内置三阶 Butterworth 滤波器的 20.5 kHz 截止频率，估算信号在 64.7 μs 后建立至 98.2%、残留串扰约为 −35 dB，但尚未实测实际阵列中滤波器引起的时隙间串扰。请对相邻选通电极施加已知幅度差或电压阶跃，测量 ADC 取样时刻的残留信号，并比较滤波器设置变化对串扰的影响。

21. 文中第 10 页第 349–365 行，作者讨论了滤波器建立时间与单电极采样率的权衡，却未说明这一约束如何应用于 1,024 电极的急性 NI 实验和慢性 Intan 实验（另见第 8 页第 263–269 行、第 13 页第 413–418 行）。请给出各模式的选通周期、取样时刻和实测残留串扰，解释建立时间如何限制单电极采样率，并说明采样率的选择依据。

22. 文中第 11 页第 367–375 行，作者报告在两只大鼠中使用 3,072 电极阵列进行急性记录，但其中一次放置损坏了 96 条读出线中的 5 条，可能影响约 160 个电极。请分别报告两次实验实际可用的读出线和电极数，并分析断线原因。

23. 文中第 11 页第 387–390 行，作者认为电极密度下降导致胡须解码性能降低，但子采样也可能同时改变覆盖面积、电极数和二维间距。请分别在固定覆盖面积和固定电极数的条件下进行消融分析，报告选点掩膜、各胡须类别的试次数及逐动物误差，以区分这些因素的贡献。建议引用 [Duraivel et al.](https://doi.org/10.1038/s41467-023-42555-1)，并参考其空间子采样分析。


24. 文中第 13 页第 412–418 行，作者报告慢性稳定性采用两只小鼠中的 1,024 电极版本，并解释其脑尺寸较小，但未说明为何急性大鼠 3,072 电极阵列没有进行相同的慢性测试。请交代跨物种及版型选择依据。

25. 文中第 13 页第 419–425 行，作者称 3D 打印头柱和保护罩允许小鼠在家笼内自由活动，但未报告头柱、玻璃窗、保护罩和连接线的尺寸及质量。请补充这些部件的设计参数，并提供行为观察或定量结果，说明植入与连接结构是否限制小鼠活动。

26. 文中第 15 页第 506–509 行，作者称 15 kHz/读出线、32:1 复用可得 244 Hz/电极带宽，但每电极采样率为 468.75 S/s，其奈奎斯特频率为 **234.375 Hz**，与第 10 页第 359–361 行所述 234 Hz 一致。请修正算术错误。

27. 文中第 16 页第 515–524 行，作者将目前的 32:1 设计外推为使用 1,024 个 Intan 输入即可连接 32,768 个电极，但未考虑行选控制线、连接器、数据吞吐、供电、串扰、产率及植入尺寸随规模增长的代价。请提供系统级扩展预算和可制造性模型，或把该数字明确标为理论寻址容量而非已验证规模。

28. 文中第 16 页第 525–537 行，作者称该平台有望广泛用于研究和临床，但证据仅来自麻醉啮齿动物的硬脑膜外记录，缺少更大动物、清醒长期记录、组织反应、临床连接及安全验证。请收敛临床转化措辞，并明确相对于 4,096 通道 TFT 阵列、5,376 通道集成系统和同复用比专用 ROIC 的优势与性能取舍（参见 [Xie et al.](https://doi.org/10.1016/j.scib.2025.11.030) [28]、[Fan et al.](https://www.nature.com/articles/s44385-026-00103-8) [16]、[Huang et al.](https://doi.org/10.1109/JSSC.2026.3711437)）。

29. 文中第 20 页第 713 行至第 21 页第 715 行，作者报告测试了小脑螺钉、接地和阵列集成参考三种配置，并选用噪声最低的一种，但未说明各实验实际采用的参考配置。请逐项注明配置，并报告三种配置在相同条件下的噪声比较。

30. 补充材料第 4–8 行，作者将阵列写为“1,204 electrodes”，与正文的 1,024 电极版型不符。请核对并更正。

31. 文中第 25 页表 1（表题第 879–880 行），作者将本文的“Scaled fabrication”标为 Yes、Xie et al. [28] 标为 No，但后者报告了工业规模产线，现有二元分类缺少统一判据。请给出基板面积、制造流程、产量、跨批良率和全功能判据，并按相同标准重新评价各项工作。

32. 文中第 25 页表 1（表题第 879–880 行），作者并列比较 Xu et al. [29] 的 2,500 个总电极、100 个体内验证电极和 28 天慢性记录，以及本文 3,072/1,024 两种阵列的数据，但各指标并不总是来自同一器件配置；表中也未纳入 [Fan et al.](https://www.nature.com/articles/s44385-026-00103-8) [16] 的系统。请按同一配置的实际验证结果重作表格，区分电极总数、同时读出数、实际可用数、噪声频带以及急性和慢性验证时长，并说明文献纳入标准。

## Review comments in English

1. On page 1, lines 13–22, you present recordings from 3,072 electrodes alongside three months of chronic stability. However, the former result comes from acute rat experiments, whereas the latter comes from chronic experiments with 1,024-electrode arrays implanted in mice. This juxtaposition may imply that the 3,072-electrode array has also undergone chronic validation. Please specify the array configuration, animal species, and validation period for each result in the abstract, and identify the array size used for chronic validation in Table 1 (page 25, lines 879–880).

2. On page 2, lines 57–70, you state that no flexible multiplexed device had previously been manufactured through a high-yield industrial process. However, the already cited [Xie et al.](https://doi.org/10.1016/j.scib.2025.11.030) [28] report industrial-scale fabrication, 4,096 electrodes, and 44 sites/mm². [Jung et al.](https://doi.org/10.1038/s41928-025-01509-9) [27] provide 65,536 addressable sites, with up to 1,024 read out simultaneously, and [Fan et al.](https://www.nature.com/articles/s44385-026-00103-8) [16] report an integrated 5,376-channel system. The 200 μm pitch of the present array corresponds to 25 sites/mm² (page 4, lines 118–125). Please compare these studies explicitly when discussing novelty, identify the specific advantages of the present work, and qualify the scope of any claim of being the “first” system.

3. On page 3, lines 71–74, you use noise values from earlier arrays measured over different frequency bands to support the claim of low noise. You also report TFT thermal noise on page 4, lines 149–150, and NI/Intan system noise on page 7, lines 236–245, although the sampling modes and integration bands differ. The methods on page 19, lines 644–653, describe detrending per-electrode time series and integrating their PSDs in grounded PBS, but do not state whether the TFTs were held on or dynamically scanned during noise measurements. The noise level of the raw 62.5 kS/s readout-line signal, the demultiplexing procedure, and possible aliasing of out-of-band noise are also unclear. Please describe the noise measurement procedure in detail and report noise both before demultiplexing at the readout line and after reconstruction of each electrode's signal, indicating any additional noise introduced by dynamic scanning. Please compare NI and Intan using the same array, grounding conditions, and a common 10–200 Hz band, and use matched bands when comparing with prior studies. NI integrated noise decreases from 64.2 ± 24.6 μV rms over 1–975 Hz to 22 ± 11.7 μV rms over 10–975 Hz. Please report the 1–10 Hz noise separately, explain its implications for slow cortical potentials, and justify the 10 Hz lower cutoff.

4. On page 3, lines 98–103, you cite the absence of cytotoxicity reported by Londoño-Ramírez et al. [22] for an earlier a-IGZO device as support for the safety of the present materials. Please provide cytotoxicity data for the completed device and characterize the tissue response after implantation.

5. On page 3, lines 100–105, you cite an 81% functional yield for a different thin-film microprocessor as evidence of process maturity, although its layout area, device count, and acceptance criteria differ from those of these arrays. On page 4, lines 139–143, you report only a 61% yield of fully functional arrays after anisotropic conductive film (ACF) bonding and attribute gate-oxide breakdown to electrostatic discharge during bonding. Please provide the full-array yields before and after bonding separately for the 1,024- and 3,072-electrode designs, explain the yield loss, and clarify how a 61% full-array yield supports the claim of scalable manufacturing.

6. On page 4, lines 135–137, you attribute conformability to the 9 μm polyimide substrate, whereas Table 1 gives a completed-device thickness of approximately 11 μm. The bending stiffness and degree of cortical conformity of the large array have not been measured. Please provide a cross-section showing the total device thickness, the minimum bending radius, and a comparison of electrical performance before and after bending.

7. On page 4, lines 144–150, you infer −98.9 dB crosstalk from an approximately 28.8 pA TFT off-state current. Please clarify how this estimate relates to the later measured crosstalk of −27.7 dB in dry conditions and approximately −25 to −29 dB in agar, and explain the mechanisms responsible for the differing values.

8. On page 4, lines 156–160, you report an increase in electrode–TFT impedance after immersion at 60 °C under continuous bias, but do not establish its effect on recording quality. Please apply the same low-amplitude calibrated signals to new and aged arrays, compare recorded amplitude, phase, noise, and the fraction of unusable electrodes across frequencies, and specify an impedance threshold for defining electrode failure.

9. On page 5, lines 174–181, you state that sampling occurs after a settling delay following TFT selection, but do not quantify the amplitude or duration of switching transients, the ADC sampling aperture, or the timing margin. Please show raw high-speed waveforms and errors as a function of sampling delay, and clarify whether samples acquired during settling are discarded or averaged.

10. On page 5, lines 188–190, you cite Supplementary Fig. 2 for dry-state crosstalk and, on page 6, lines 192–194, Supplementary Fig. 3 for the two-region agar model. Supplementary Fig. 2 actually shows the dual-gel setup, whereas Supplementary Fig. 3 shows dry-state crosstalk (Supplementary Information, lines 40–53). Please check and correct both figure citations.

11. On page 6, lines 210–229, you propose that Ir electrodes couple predominantly capacitively rather than through charge transfer and therefore provide intrinsic series DC blocking. However, the contributions of open-circuit potential, finite Faradaic leakage, and readout input-bias current to the measured DC offset remain unclear. Please provide a circuit model that includes charge-transfer resistance, the double layer or constant-phase element (CPE), solution resistance, TFT on-resistance, and input impedance, together with testable predictions for DC offset and low-frequency gain.

12. On page 6, lines 217–235, you attribute the low DC offset to Ir electrodes, but do not compare Ir with commonly used Au or Pt under matched electrode area, TFT, interconnect, and encapsulation conditions. Please fabricate geometrically matched Au, Pt, and Ir arrays and compare cyclic voltammetry (CV), electrochemical impedance spectroscopy (EIS), open-circuit potential, switching-induced offset, noise, signal gain, and aging drift to establish the role of electrode material. Please also compare the present Ir interface with the capacitive TiN interface used by Jung et al. [27] and the insulating-layer-mediated capacitive coupling used by Chiang et al. [18], clarifying its specific advantages.

13. On page 6, lines 222–230, you infer “no charge transfer” from the absence of prominent redox peaks in cyclic voltammetry and of a resistive plateau in very-low-frequency EIS. The scope of this inference is unclear. Please explain which charge-transfer processes each measurement can exclude and whether the conclusion is limited to the tested potential and frequency ranges and the sensitivity of the measurements.

14. On page 6, lines 222–230, you cite Supplementary Fig. 4 for the electrode–TFT impedance model, although the model appears in Supplementary Fig. 5. Conversely, the 256-electrode high-bandwidth subset discussed on page 8, lines 288–296, is cited as Supplementary Fig. 5 but appears in Supplementary Fig. 4 (Supplementary Information, lines 71–74). Please check and correct both figure references.

15. On page 6, lines 230–235, you report a within-line DC-offset span of 2.29 ± 1.12 mV measured with the NI DAQ and Intan systems. The method on page 19, lines 635–643, first subtracts the mean offset of each readout line from its 32 electrodes. This processing does not demonstrate that the absolute input offsets of the line remain within Intan's ±5 mV range. Please report the pre-subtraction offset extrema for each line, the fraction of saturated channels, and the effect of the front-end high-pass settings on DC-offset measurement.

16. On page 7, lines 254–258, the Figure 2 legend labels both the CV and EIS panels “(c)” and then proceeds to “(e).” It also contains the phrase “with lo input range of ± 5mV.” Please relabel the second “(c)” as “(d),” correct the typographical error, and use consistent spacing between values and units and consistent panel labels throughout the legend.

17. On page 8, lines 270–280, you use deflection of whisker C2 to illustrate evoked responses in S1 and S2, but do not explain why C2 was chosen as the representative stimulus. Please state the selection criterion and indicate whether stimulation of the other whiskers produced comparable spatial response patterns and SNRs.

18. On page 10, lines 328–365, you describe interfacing the array to Intan headstages as straightforward. The methods on page 18, lines 594–603, indicate that a Pico drives the shift registers and level shifters used to generate TFT selection signals, with multiplexing synchronized to the Open Ephys sampling clock. However, the source of the supply rails needed for the −0.6/+2 V levels, the timing of selection edges relative to ADC sampling, and protections against abnormal switching remain unclear. Please provide the power-supply and common-ground scheme, a complete timing diagram, synchronization-error measurements, and tests of current-limiting or overvoltage protection for the input stage and TFTs.

19. On page 10, lines 340–348, you state that the effective capacitance of the Ir interface is not mismatched to Intan's 12 pF input capacitance. However, the cited values of 1 nF at 10 kHz and 200 nF at 0.1 mHz are not endpoints of the stated 0.1–1,000 Hz recording band, and the effective capacitance of a constant-phase element varies with frequency. Please define the capacitance ratio or degree of signal attenuation that would constitute a mismatch, and provide interface impedance, gain, and phase data over the relevant recording band to show why the Ir interface meets this criterion.

20. On page 10, lines 349–365, you use the 20.5 kHz cutoff of the Intan third-order Butterworth filter to estimate 98.2% settling after 64.7 μs and approximately −35 dB residual crosstalk, but do not measure filter-induced inter-slot crosstalk in the actual array. Please apply a known amplitude difference or voltage step to consecutively selected electrodes, measure the residual at the ADC sampling instant, and compare crosstalk under different filter settings.

21. On page 10, lines 349–365, you discuss the trade-off between filter settling time and per-electrode sampling rate, but do not explain how this constraint applies to the acute 1,024-electrode NI experiment and the chronic 1,024-electrode Intan experiment (see also page 8, lines 263–269, and page 13, lines 413–418). Please report the selection period, sampling instant, and measured residual crosstalk for each mode. Please explain how settling time limits the per-electrode sampling rate and how the operating rates were chosen.

22. On page 11, lines 367–375, you report acute recordings with a 3,072-electrode array in two rats, but five of 96 readout lines were damaged during one placement, potentially affecting approximately 160 electrodes. Please report the number of functional readout lines and electrodes in each experiment and analyze the cause of line damage.

23. On page 11, lines 387–390, you attribute reduced whisker-decoding performance to lower electrode density, although subsampling may also change coverage, electrode count, and two-dimensional spacing. Please perform ablations that separately hold coverage and electrode count constant, and report the selection masks, trial counts for each whisker class, and per-animal errors to distinguish these effects. Please consider citing [Duraivel et al.](https://doi.org/10.1038/s41467-023-42555-1) and their spatial-subsampling analysis.

24. On page 13, lines 412–418, you report chronic stability using 1,024-electrode arrays implanted in two mice and explain this choice by the smaller size of the mouse brain. However, you do not explain why the 3,072-electrode array used acutely in rats was not evaluated chronically. Please clarify the rationale for choosing different species and array configurations for the acute and chronic studies.

25. On page 13, lines 419–425, you state that the 3D-printed headpost and protective cap allow mice to move freely in their home cages, but do not report the dimensions or masses of the headpost, glass window, cap, and connecting cable. Please provide these design parameters and behavioral observations or quantitative measurements showing whether the implant and connection restrict spontaneous movement.

26. On page 15, lines 506–509, you state that 15 kHz sampling per readout line with 32:1 multiplexing yields a 244 Hz bandwidth per electrode. The per-electrode sampling rate is 468.75 samples/s, giving a Nyquist frequency of **234.375 Hz**, consistent with the 234 Hz stated on page 10, lines 359–361. Please correct this arithmetic error.

27. On page 16, lines 515–524, you extrapolate the current 32:1 architecture to 32,768 electrodes using 1,024 Intan inputs. This projection does not account for the scaling of row-select controls, connectors, data throughput, power, crosstalk, manufacturing yield, or implant dimensions. Please provide a system-level scaling budget and manufacturability analysis, or clearly identify 32,768 as a theoretical addressable capacity rather than a validated device scale.

28. On page 16, lines 525–537, you suggest broad research and clinical applicability, although the present in vivo evidence consists of epidural recordings in anesthetized rodents. Larger-animal or awake chronic recordings, tissue-response data, and clinical integration and safety evidence are lacking. Please moderate the clinical-translation claims and specify the advantages and trade-offs relative to the 4,096-channel TFT array of [Xie et al.](https://doi.org/10.1016/j.scib.2025.11.030) [28], the 5,376-channel integrated system of [Fan et al.](https://www.nature.com/articles/s44385-026-00103-8) [16], and the dedicated readout IC of [Huang et al.](https://doi.org/10.1109/JSSC.2026.3711437) with the same multiplexing ratio.

29. On page 20, line 713, to page 21, line 715, you state that cerebellar-screw, ground, and array-integrated reference configurations were tested and that the quietest was selected. However, the reference used in each experiment is not identified. Please specify the configuration for each experiment and compare the noise obtained with all three configurations under matched conditions.

30. In the Supplementary Information, lines 4–8, you refer to “1,204 electrodes,” which is inconsistent with the 1,024-electrode configuration described in the main text. Please verify and correct the electrode count.

31. In Table 1 on page 25 (caption, lines 879–880), you mark “Scaled fabrication” as “Yes” for the present work and “No” for Xie et al. [28], although their study reports an industrial-scale production line. This binary classification lacks a consistent criterion. Please specify substrate area, fabrication process, production volume, across-batch yield, and criteria for a fully functional device, and reassess the compared studies using the same standard.

32. In Table 1 on page 25 (caption, lines 879–880), you place the 2,500 total electrodes, 100 electrodes validated in vivo, and 28-day chronic duration reported by Xu et al. [29] alongside results from the present 3,072- and 1,024-electrode designs, although these metrics do not always come from the same device configuration. The table also omits newer systems such as that of [Fan et al.](https://www.nature.com/articles/s44385-026-00103-8) [16]. Please reconstruct the table using results validated for the same configuration, distinguish total electrode count, simultaneous readout count, number of functional electrodes, noise bandwidth, and acute and chronic validation periods, and state the criteria for including comparator studies.
