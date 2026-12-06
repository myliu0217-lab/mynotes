# 《Nanoelectronics: A Molecular View》阅读笔记：亚阈值摆幅与新型开关

> 阅读起点：第 28 章末的 “Boltzmann tyranny”（§28.3–28.4）；按公式依赖回读第 12、18、2、14、15、5、19、25、27 章，再顺读第 29 章。下文的页码均为**书内印刷页码**；这份扫描 PDF 的文件页码约等于印刷页码 + 23。公式编号沿用原书。书中的文字、推导以及我补出的步骤分别用“原书”“补全”“核对”标明。

## 1. 先抓住作者要解决的问题

普通 MOSFET 用栅压降低源端到沟道的势垒，让接触中的电子**热激发越过势垒**。若漏电流需要降低 $N$ 个十进数量级，且亚阈值摆幅为常数 $S$，则所需栅压范围为 $\Delta V_G=NS$。这使供电电压难以继续降低，而动态开关能耗随 $CV^2$ 增加；关态漏电又增加静态能耗。作者在第 2 章给出速度、能量与可靠性的背景（§2.1、§2.6，页 13–22），在第 28 章把问题归结为：**怎样让电流对栅压的响应，比接触费米分布的热尾更陡？**（页 450–452）

这里的“玻尔兹曼限制”有明确适用范围：热激发注入、平滑或只作刚性平移的透射谱、无额外的栅控滤波、亚阈值非简并区，以及给定的栅控效率。它不是任意晶体管或任意温度下的普遍下界。60 mV/dec 只对应约 300 K、理想栅控效率为 1 的条件。

## 2. 从第 28 章回读：推导所需的三个前提

### 2.1 第 12 章：Landauer 电流与热展宽

令 $q>0$ 为元电荷，$f_j(E)=1/[1+\exp((E-\mu_j)/(k_BT))]$ 为两个接触的费米函数，$M(E)$ 为横向传播模式数，$\bar T(E,V_G)$ 为模式平均透射率。第 12 章式 (12.4)–(12.5)（页 173）给出

$$
I=\frac{q}{h}\int_{-\infty}^{\infty}\! dE\,\mathcal T(E,V_G)[f_s(E)-f_d(E)],
\qquad \mathcal T=M\bar T . \tag{A}
$$

书中也把热效应表示为零温能窗与 $F_T(E)=-\partial f/\partial E$ 的卷积，得到式 (12.8)（页 174–175）。**补全**其关键一步：

$$
f(E-\mu)=\int_{-\infty}^{\mu}F_T(E-\varepsilon)\,d\varepsilon,
\quad
f_s(E)-f_d(E)=\int_{\mu_d}^{\mu_s}F_T(E-\varepsilon)\,d\varepsilon.
$$

把第二式代入 (A) 并交换两个积分，就得到第 28 章式 (28.2) 的“透射谱 $\mathcal T$ 与热展宽函数 $F_T$ 卷积后，再在偏压窗内积分”的写法（页 451）。它说明：若透射谱只有一条随栅压平移的陡峭能量边，接触的热展宽仍会决定观测到的斜率。

### 2.2 第 18 章：栅压能把势垒移动多少

第 18 章将沟道电势写为栅、源、漏电压的电容分压。弹道 MOSFET 的非简并近似式 (18.36)（页 275）含有 $\exp[q(\alpha_GV_G+\alpha_DV_D)/k_BT]$，其中 $\alpha_G$ 是栅控系数；式 (18.31)–(18.32)（页 271–273）进一步展示量子电容会影响能级移动。固定源漏电压时，可把导带边或势垒顶写为

$$
E_b(V_G)=E_{b0}-q\alpha_GV_G,
\qquad \alpha_G=-\frac{1}{q}\frac{dE_b}{dV_G}.
\tag{B}
$$

简单小信号电容模型中，$\alpha_G\simeq C_G/(C_G+C_S+C_D+C_Q)$（具体要按器件包含耗尽电容等项）。因此 $0<\alpha_G\leq1$ 是通常的无内部增益静电栅控情形；栅控不理想会使摆幅变大。不要把 $\alpha_G$ 与第 18 章的电流增益或器件跨导混为一谈。

### 2.3 第 2 章：为何关心每十倍电流所需的电压

第 2 章式 (2.19)–(2.20)（页 20）把越过势垒的热概率写成 $\Pi_{\rm err}\sim e^{-E_b/k_BT}$，并将容许错误概率与所需电压联系起来。该论证给出了**可靠性与漏电为何需要足够高的势垒**的直观背景；严格的晶体管电流斜率仍应从第 12 章的输运式推导，不能直接把单次错误概率等同于电流。电路所需的 ON/OFF 比和实际能耗还依赖负载、时序、漏电及器件面积。

## 3. 把第 28 章式 (28.3) 的跳步补齐

定义局部亚阈值摆幅（单位 V/dec）：

$$
S\equiv\left(\frac{d\log_{10}I}{dV_G}\right)^{-1}
=\frac{\ln10}{d\ln I/dV_G}. \tag{C}
$$

考虑最理想的热发射模型：$\mathcal T(E,V_G)=\mathcal T_0\Theta(E-E_b(V_G))$，其中 $\mathcal T_0$ 暂不依赖栅压或能量；栅压仅按 (B) 移动注入边。由 (A) 得到一个无需先用玻尔兹曼近似的精确积分：

$$
I=\frac{q\mathcal T_0 k_BT}{h}
\left[\ln\!\left(1+e^{(\mu_s-E_b)/k_BT}\right)
-\ln\!\left(1+e^{(\mu_d-E_b)/k_BT}\right)\right]. \tag{D}
$$

**补全 (D)**：$\int_{E_b}^{\infty} f(E-\mu)\,dE=k_BT\ln[1+e^{(\mu-E_b)/k_BT}]$。在亚阈值非简并区 $E_b-\mu_s\gg k_BT$，又令 $\mu_s-\mu_d=qV_D$，则 $\ln(1+x)\simeq x$，所以

$$
I\simeq\frac{q\mathcal T_0 k_BT}{h}
e^{-(E_b-\mu_s)/k_BT}\bigl(1-e^{-qV_D/k_BT}\bigr).
\tag{E}
$$

固定 $V_D,T$ 后，将 (B) 代入 (E)：

$$
\frac{d\ln I}{dV_G}=\frac{q\alpha_G}{k_BT},
\qquad
\boxed{S_0=\frac{k_BT\ln10}{q\alpha_G}}. \tag{F}
$$

这正是原书式 (28.3)（页 452）的意思。约 300 K 时，$k_BT/q\simeq25.85$ mV，故 $S_0\simeq59.5/\alpha_G$ mV/dec；$\alpha_G=1$ 才约为 60 mV/dec。若电流要改变 $10^N$ 倍，(F) 给出 $\Delta V_G\simeq NS_0$，前提是该电压范围内斜率近似不变。第 29 章页 454 再次用这个结果比较 TFET 与普通 MOSFET。

**推导的边界**：式 (E) 用了非简并费米尾；式 (F) 还假定模式数与透射幅度不随栅压突变，且其他漏电通道可以忽略。低于 60 mV/dec 的观察值必须说明测量的电流区间、温度、正反扫和是否存在迟滞，不能仅由某个瞬时斜率断言低能耗。

## 4. 作者怎样把限制推广为设计准则：式 (28.4)

第 28 章 §28.4（页 452）的关键转向是：除了平移注入边，还可让栅压**改变透射函数本身**。写 $\mathcal T=M\bar T$ 后，若非简并热尾贡献可提取为 $e^{q\alpha_GV_G/k_BT}$，其余因子记作 $A(V_G)>0$，则

$$
I(V_G)\simeq I_*e^{q\alpha_GV_G/k_BT}A(V_G),
\quad
\boxed{S^{-1}=\frac{1}{\ln10}\left[\frac{q\alpha_G}{k_BT}
+\frac{d\ln A}{dV_G}\right]}. \tag{G}
$$

这是书中式 (28.4) 的量纲明确写法。$A$ 可以来自能窗内透射率、传播模式数、接触能量滤波，或它们的组合。若把第二项写为“模式平均 $\partial\ln\bar T/\partial V_G$”，则平均权重必须与电流积分一致；若 $M$ 也变动，还要计入 $\partial\ln M/\partial V_G$。**更一般且无需分离近似的恒等式**是

$$
\frac{d\ln I}{dV_G}=
\frac{\displaystyle\int dE\,\partial_{V_G}\{\mathcal T(E,V_G)[f_s-f_d]\}}
{\displaystyle\int dE\,\mathcal T(E,V_G)[f_s-f_d]}.
\tag{H}
$$

当源漏接触分布不随栅压变动时，只需对 $\mathcal T$ 求导。它包含移动边界的贡献，也包含栅压对透射形状、幅度与模式数的贡献。第 29 章的四类例子，就是 (H) 中这些贡献的具体实现。

## 5. 第 29 章：四类“新型开关”按同一公式阅读

### 5.1 §29.1 TFET：栅控透射能窗的宽度及幅度（页 453–457）

**回读**：第 14 章式 (14.8)–(14.9)（页 202）给出 WKB 三角势垒的带间/Zener 隧穿指数；第 12 章给电流积分。TFET 的源价带与沟道导带只有在能量上相交时才有带间隧穿；栅压改变重叠宽度 $W(V_G)$，也改变隧穿电场和透射幅度。与普通 MOSFET 的热尾注入相比，多出一个由带边决定的、原则上不需热展宽的截止窗（原书图 29.1）。

**补全书中式 (29.2)–(29.3) 略去的求导**。用自洽的窗口记号，写

$$
I(V_G)=K T_0(V_G)\int_{E_-(V_G)}^{E_+(V_G)}F(E,V_G)\,dE,
\quad W=E_+-E_->0,
\tag{I}
$$

其中 $F=M(E)[f_s(E)-f_d(E)]$，$K$ 为常数。设积分为 $J$，Leibniz 求导法则给出

$$
\frac{d\ln I}{dV_G}=
\frac{d\ln T_0}{dV_G}
+\frac{F(E_+)E_+'-F(E_-)E_-'+\int_{E_-}^{E_+}\partial_{V_G}F\,dE}{J}.
\tag{J}
$$

若窄窗口内 $F\simeq F_0$ 不变、$W=\Delta\Phi=q\alpha_T(V_G-V_T)$，则 $J\simeq F_0W$，窗口项是 $q\alpha_T/W$，**不是**一个未归一化的费米函数之差。按第 14 章式 (14.9) 取固定隧穿势垒高度 $E_G$ 和电场 $\mathcal E=(E_G+W)/(q\Lambda)$，可写 $T_0=\exp[-A/(E_G+W)]$，其中量纲为能量的 $A=4\Lambda\sqrt{2mE_G^3}/(3\hbar)$。于是

$$
\frac{d\ln I}{dV_G}\simeq q\alpha_T
\left[\frac1W+\frac{A}{(E_G+W)^2}\right],
\qquad
S\simeq\frac{\ln10}{q\alpha_T[1/W+A/(E_G+W)^2]}.
\tag{K}
$$

这里第一项是**能窗开启**，第二项是**隧穿幅度增加**。理想情况下 $W\to0^+$ 时 $S\to0$，但同时 $I\to0$；不能把零电流附近的局部斜率当成数个 decade 内均可维持的摆幅。原书也指出实际难点是兼顾足够大的 ON 电流、可维持数个 decade 的陡斜率，以及界面陷阱造成的漏电底（页 456–457）。

**核对原书记号**：页 454 文字称三角势垒高度为 $E_G+\Delta\Phi$，并令电场为 $(E_G+\Delta\Phi)/(q\Lambda)$；直接代入式 (14.9) 不会得到页 454 式 (29.1) 所印的 $E_G^{3/2}/(E_G+\Delta\Phi)$ 指数。后者对应固定的隧穿能隙高度 $E_G$、随重叠增加的电场；按原书给出的电场定义，式 (29.1) 指数中另一个显式的 $q$ 也应约掉。页 454–455 的带边定义、积分上下限未清楚保持“阈值处能窗宽度为零”。因此 (I)–(K) 明确把 $W$ 定义为实际重叠窗；它保留作者要表达的两种栅控作用，但不是对原书每个记号的无条件照抄。原书式 (29.3) 第一项未除以电流积分，按所印形式还存在量纲问题；(J) 是可复核的改写。

### 5.2 §29.2 石墨烯 p–n 结：栅控“透射禁带”（页 457–460）

**回读**：第 5 章式 (5.11)、(5.14)（页 72–73）说明石墨烯的 Dirac 色散与赝自旋；第 15 章式 (15.9)–(15.14)（页 217–221）给出横向动量守恒、类似 Snell 定律的折射与角度依赖透射。普通石墨烯 p–n 结在法向入射时有 Klein 透射，单靠结电势难以关断；第 29 章增加遮挡或倾斜的第二结，**几何上排除法向入射通道**。当最大可透射角 $\theta_C$ 小于几何截止角 $\delta$ 时，某段能量没有可通过的模式。这里形成的是**透射禁带**，不要求石墨烯本身打开材料带隙（原书图 29.2，式 (29.4)）。

**补全式 (29.5)–(29.7)**。令 $s=\sin\delta$、$\Delta V_G=V_{G1}-V_{G2}$。由原书临界角关系分别解出禁带两侧边缘：

$$
E_C=-qV_{G2}+\frac{q\Delta V_Gs}{1-s},\qquad
E_V=-qV_{G2}-\frac{q\Delta V_Gs}{1+s},
$$

$$
E_{\rm gap}^{(\rm trans)}=E_C-E_V
=q\Delta V_G\frac{2s}{1-s^2}
=q\Delta V_G\frac{2\sin\delta}{\cos^2\delta}.
\tag{L}
$$

固定 $V_{G1}$ 扫 $V_{G2}$，有 $|dE_C/dV_{G2}|=q/(1-s)$、$|dE_V/dV_{G2}|=q/(1+s)$。若各边缘附近的电流仍由费米尾控制，套用 (F) 得两侧的局部摆幅

$$
S_C=S_0(1-s),\qquad S_V=S_0(1+s),
\quad S_0=k_BT\ln10/q.
\tag{M}
$$

这就是式 (29.7) 中的 $1\pm\sin\delta$：**一侧变陡，另一侧变缓**，不能把两侧都写成改善。作者指出边缘散射会破坏角度过滤，使被拒绝的电子经多次反射后重新以小角度入射（页 460）。

### 5.3 §29.3 离子通道与纳米机械继电器：栅控透射幅度（页 460–465）

**回读**：第 19 章式 (19.1)（页 281）将 Landauer 电流对构型角 $\theta$ 作玻尔兹曼平均；式 (19.3)–(19.8)（页 283–285）给出悬臂梁势能 $U(\theta,V_G)$ 与失稳条件。电子穿过悬臂梁与漏极之间的空气隙，WKB 给 $\bar T\propto\exp[-2\kappa t_{\rm air}(\theta)]$，其中 $t_{\rm air}=h-L\sin\theta$。

若悬臂梁足够硬，角分布很窄，可用最可能的 $\theta^*(V_G)$ 代替平均：

$$
\frac{d\ln I}{dV_G}
\simeq\frac{q\alpha_G}{k_BT}
+2\kappa L\cos\theta^*\frac{d\theta^*}{dV_G}.
\tag{N}
$$

这是原书式 (29.9) 的量纲一致形式；其第一项印为 $\beta$，若横轴真是伏特，应为 $q\beta$（若把 $qV_G$ 当作能量坐标，则可写 $\beta$）。两项分别是费米尾的电子贡献、几何运动导致的透射幅度贡献。由 (C) 可知两项对 **$S^{-1}$** 相加，而不是 $S$ 本身相加，对应原书式 (29.10)。

**补全“为何临界点斜率巨大”**：稳态角满足 $U_\theta(\theta^*,V_G)=0$。对栅压隐式微分，

$$
\frac{d\theta^*}{dV_G}=-\frac{U_{\theta V}}{U_{\theta\theta}}.
\tag{O}
$$

在原书式 (19.5) 的失稳点，$U_\theta=U_{\theta\theta}=0$，局部近似 (O) 会发散，因此 (N) 可显示极陡的瞬时转折。**但发散并非真实器件的无限跨导**：第 19 章的零涨落/单一构型近似此时失效。保留完整的 $P(\theta|V_G)=e^{-\beta U}/Z$ 后，

$$
\frac{d\ln\langle\bar T\rangle}{dV_G}
=\frac{\langle\partial_{V_G}\bar T\rangle
-\beta\,\operatorname{Cov}(\bar T,\partial_{V_G}U)}
{\langle\bar T\rangle}.
\tag{P}
$$

若透射率只通过 $\theta$ 依赖栅压，第一项为零，剩下的协方差项正是原书式 (29.12) 的含义。积分会把尖峰展宽；黏附又可能造成正反扫阈值不同。原书式 (29.14) 用 Fokker–Planck 方程处理有限扫描速率下的非平衡角分布，并说明慢扫描趋向玻尔兹曼分布、迟滞消失（页 464–465）。离子通道的类比是多个电荷协同移动，让一个栅控动作改变较多传输电荷；不能把生物通道的数值直接当作 CMOS 设计指标。

### 5.4 §29.4 Mott/金属绝缘体转变：栅控带隙及有效质量（页 465–468）

**回读**：第 27 章式 (27.13)–(27.15)（页 424–425）把反自旋占据产生的库仑排斥写入平均场能级/Green 函数；第 25 章式 (25.33)–(25.34)（页 402）用 Gutzwiller 投影说明关联可压窄有效带宽。第 29 章把它们化为一个随载流子密度而变的有效排斥 $U(n)$：电子减少 → 屏蔽变弱 → 排斥与有效隙增加 → 电子进一步减少。栅压若触发这种正反馈，$M\bar T$ 会比单纯的费米尾移动得快。

**补全式 (29.15) 的斜率**。书中玩具模型取

$$
n=n_0\exp\!\left[\frac{qV_G-U(n)}{k_BT}\right].
\tag{Q}
$$

对 $V_G$ 求导并令 $x=d\ln n/dV_G$，注意 $dn/dV_G=nx$：

$$
x=\beta[q-U'(n)nx]
\quad\Longrightarrow\quad
\boxed{\frac{d\ln n}{dV_G}=\frac{\beta q}{1+\beta nU'(n)}}.
\tag{R}
$$

在**电流近似正比于 $n$、迁移率和其他透射因素不变**的附加假设下，

$$
S\simeq\frac{k_BT\ln10}{q}\,[1+\beta nU'(n)].
\tag{S}
$$

原书式 (29.18) 的 $U(n)=U_0/[1+a_0^2\kappa(n)^2]$、$\kappa\propto n^{1/3}$，故 $U'(n)<0$，(S) 的括号小于 1，体现陡峭开关。若括号趋零，单值平衡解的微分斜率发散；继续越过零则说明该分支不稳定，不能把负摆幅当作物理结果，须处理相变、涨落与可能的迟滞。式 (29.16)–(29.18) 是示意模型，不足以从材料名直接预测实验摆幅。

**核对有效质量**：原书第 25 章式 (25.34) 给跳跃重整化 $\gamma^*=1-(U/U_c)^2$，并说明 $m^*/m=1/\gamma^*$。第 29 章页 468 把质量比写成 $(1-U/U_c)^2$，与前式不一致，且无法描述临界点处质量增大；阅读时应按第 25 章推导使用 $m^*/m=[1-(U/U_c)^2]^{-1}$（限于该模型的金属侧）。

## 6. 原书公式逐式对照与完整演算

前面第 1–5 节给出阅读路线；本节把原书第 28 章末及第 29 章的公式依编号列全，并将书中省略的求导步骤写出。**“原书”表示扫描页上的式子；“推导”表示依据原书模型补出的步骤；“核对”表示原式存在记号、量纲或符号歧义。**以下统一取 $q>0$，$\beta=(k_BT)^{-1}$；能量增量 $\Delta\Phi$ 与电压增量的关系写作 $d\Delta\Phi/dV_G=q\alpha_T$，不把 eV 与 V 混用。

### 6.1 第 12 章 $\rightarrow$ 第 28 章：热卷积与 $60$ mV/dec

第 12 章式 (12.1)、(12.4)、(12.5) 分别把每个模式的电流、模式求和、有限温 Landauer 电流连接起来：

$$
I_0=\frac{q}{h},\qquad
\sum_i T_i(E)=\bar T(E)M(E),\qquad
I=\frac{q}{h}\int_{-\infty}^{\infty}dE\,\bar T(E)M(E)\,[f_1(E)-f_2(E)].
\tag{12.1, 12.4, 12.5}
$$

这里 $\bar T$ 是每个模式的平均透射率；总透射谱是 $\mathcal T=\bar TM$。定义热展宽核，并直接对费米函数求导：

$$
f(E-\mu)=\frac{1}{1+e^{\beta(E-\mu)}},
\qquad
F_T(E-\mu)\equiv-\frac{\partial f(E-\mu)}{\partial E}
=\frac{\beta e^{\beta(E-\mu)}}{[1+e^{\beta(E-\mu)}]^2}
=\frac{1}{4k_BT}\operatorname{sech}^{2}\!\frac{E-\mu}{2k_BT}.
\tag{6.1}
$$

由于 $\int_{-\infty}^{\infty}F_T(x)\,dx=1$，并且 $f(E-\mu)\to0$ 当 $\mu\to-\infty$，有

$$
f(E-\mu)=\int_{-\infty}^{\mu}F_T(E-\varepsilon)\,d\varepsilon,\qquad
f(E-\mu_1)-f(E-\mu_2)
=\int_{\mu_2}^{\mu_1}F_T(E-\varepsilon)\,d\varepsilon.
\tag{6.2}
$$

将 (6.2) 代入 Landauer 式，并交换积分次序：

$$
\begin{aligned}
I
&=\frac{q}{h}\int_{\mu_2}^{\mu_1}d\varepsilon
\int_{-\infty}^{\infty}dE\,\mathcal T(E,V_G)F_T(E-\varepsilon)\\
&=\frac{q}{h}\int_{\mu_2}^{\mu_1}d\varepsilon\,
[\mathcal T(\,\cdot\,,V_G)\otimes F_T](\varepsilon).
\end{aligned}
\tag{6.3}
$$

**原书式 (28.2)** 写成

$$
I=\frac{q}{h}\int_{\mu_1}^{\mu_2}dE\,
[\bar T M\otimes F_T],\qquad F_T=-\frac{\partial f}{\partial E}.
\tag{28.2}
$$

其积分上下限沿用该处的接触编号；(6.3) 选 $\mu_1>\mu_2$ 与正向电流，避免电流符号歧义。卷积的物理含义很具体：一条零温时无限锐利的谱边，在有限温接触测量中要与宽度约 $k_BT$ 的 $F_T$ 卷积。

为了算斜率，不必只说“热尾决定限制”。令导带注入边 $E_b(V_G)=E_{b0}-q\alpha_GV_G$，模式透射谱在阈值附近取 $\mathcal T_0\Theta(E-E_b)$。把费米函数逐项积分：

$$
\int_{E_b}^{\infty}\frac{dE}{1+e^{\beta(E-\mu)}}
=k_BT\ln\!\left[1+e^{\beta(\mu-E_b)}\right],
\tag{6.4}
$$

$$
I=\frac{q\mathcal T_0k_BT}{h}
\ln\frac{1+e^{\beta(\mu_1-E_b)}}{1+e^{\beta(\mu_2-E_b)}}.
\tag{6.5}
$$

在 $E_b-\mu_1\gg k_BT$ 的亚阈值区，用 $\ln(1+x)=x+O(x^2)$，并设 $\mu_1-\mu_2=qV_D$：

$$
\begin{aligned}
I&\simeq \frac{q\mathcal T_0k_BT}{h}
\left[e^{\beta(\mu_1-E_b)}-e^{\beta(\mu_2-E_b)}\right]\\
&=\underbrace{\frac{q\mathcal T_0k_BT}{h}
e^{\beta(\mu_1-E_{b0})}(1-e^{-\beta qV_D})}_{\text{固定 }V_D,T\text{ 时与 }V_G\text{ 无关}}
e^{\beta q\alpha_GV_G}.
\end{aligned}
\tag{6.6}
$$

于是按摆幅的定义逐步换底：

$$
\frac{d\log_{10}I}{dV_G}
=\frac{1}{\ln10}\frac{d\ln I}{dV_G}
=\frac{\beta q\alpha_G}{\ln10},
\qquad
\boxed{S=\left(\frac{d\log_{10}I}{dV_G}\right)^{-1}
=\frac{k_BT\ln10}{q\alpha_G}}.
\tag{28.3}
$$

这与第 18 章式 (18.36) 的非简并指数 $e^{q(\alpha_GV_G+\alpha_DV_D)/k_BT}$ 相接：固定 $V_D$ 后只有 $V_G$ 指数决定斜率。若采用简单电容分压，$\alpha_G\simeq C_G/(C_G+C_S+C_D+C_Q)$；因而 $\alpha_G<1$ 使 $S$ **大于**约 $59.5$ mV/dec（300 K）。原书式 (28.3) 将 $\bar g_m$ 同时记作 $S^{-1}$；严格说，$\partial\ln I/\partial V_G$ 与 $\partial\log_{10}I/\partial V_G$ 相差 $\ln10$，阅读后文的 $\bar g_m$ 要留意作者在哪种对数基底下定义它。

**原书式 (28.4)** 允许 $\bar T(E,V_G)$ 自身随栅压变：

$$
S^{-1}
=\frac{q\alpha_G\beta+
\overline{\partial\ln\bar T/\partial V_G}}{\ln10}.
\tag{28.4}
$$

把式子写成严格的积分导数可看清“上横线”的权重。若 $f_1-f_2$ 对栅压固定，则

$$
\frac{d\ln I}{dV_G}
=\frac{\int dE\,\mathcal T(f_1-f_2)
\left[\partial_{V_G}\ln \bar T+\partial_{V_G}\ln M\right]}
{\int dE\,\mathcal T(f_1-f_2)}.
\tag{6.7}
$$

式 (6.7) 在 $\bar T,M>0$ 的区域成立；阶跃边须用分布导数或移动积分边界处理。若已把刚性平移贡献 $q\alpha_G\beta$ 单独提取，则剩余项才是式 (28.4) 中的“额外”平均；不能既从 (6.7) 计算总导数，又再加一次热尾项。若 $M$ 也随栅压改变，原书略写的式 (28.4) 还须补上模式数项。

### 6.2 第 14 章 $\rightarrow$ TFET：式 (29.1)–(29.3) 的窗口求导

第 14 章式 (14.8) 的 WKB 透射近似是

$$
T(E)\sim\exp\!\left[-2\int_{x_a}^{x_b}
\frac{\sqrt{2m[U(x)-E]}}{\hbar}\,dx\right].
\tag{14.8}
$$

对三角势垒 $U(x)-E=U_0-q\mathcal Ex$，转折点 $x_b=U_0/(q\mathcal E)$。换元 $u=U_0-q\mathcal Ex$，把原书式 (14.9) 的积分补全：

$$
\begin{aligned}
2\int_0^{x_b}\frac{\sqrt{2m(U_0-q\mathcal Ex)}}{\hbar}\,dx
&=\frac{2\sqrt{2m}}{\hbar q\mathcal E}
\int_0^{U_0}u^{1/2}\,du\\
&=\frac{4\sqrt{2m}\,U_0^{3/2}}{3\hbar q\mathcal E},\\
T_Z&\sim\exp\!\left[
-\frac{4\sqrt{2m}\,U_0^{3/2}}{3\hbar q\mathcal E}
\right].
\end{aligned}
\tag{14.9}
$$

**原书式 (29.1)** 给 TFET 的带间隧穿一个能量开窗：

$$
T_{\mathrm{Zener}}\sim
\exp\!\left[-\frac{4q\Lambda\sqrt{2mE_G^{3}}}
{3\hbar(E_G+\Delta\Phi)}\right]
\left[\Theta(E-E_C^{i})-\Theta(E-E_V^{p})\right].
\tag{29.1}
$$

其中 $\Lambda$ 是书中指定的隧穿距离，$\Delta\Phi$ 是栅压引起的带边重叠能量；$\Theta$ 是阶跃函数。**原书式 (29.2)** 进一步写

$$
I=\frac{2q}{h}\int_{E_C^{i}}^{\,E_C^{i}+E_G+\Delta\Phi}\!\!dE\,
\exp\!\left[-\frac{4q\Lambda\sqrt{2mE_G^{3}}}
{3\hbar(E_G+\Delta\Phi)}\right]
M(E)\,[f(E-E_p)-f(E-E_i)].
\tag{29.2}
$$

式 (29.2) 的 $2$ 是自旋简并因子；如果 $M$ 已包含自旋，就不能再乘 $2$。这里 $E_p,E_i$ 为两侧接触的化学势，区别于带边 $E_V^p,E_C^i$。原文同时写 $E_C^i=E_V^p-(E_G+\Delta\Phi)$、$E_V^p<E<E_C^i$，而这两个不等式无法同时成立；式 (29.1) 的阶跃差及式 (29.2) 的上下限也没有清楚给出阈值 $\Delta\Phi=0$ 时宽度为零的窗口。为检验作者的机制，下式改用**实际交叠边** $E_-(V_G),E_+(V_G)$，并明确定义 $W=E_+-E_-$，只在 $W>0$ 的区间讨论：

$$
I(V_G)=K e^{-A/(E_G+W)}
\underbrace{\int_{E_-}^{E_+}F(E,V_G)\,dE}_{J(V_G)},
\quad
F=M(E,V_G)[f_p(E)-f_i(E)],
\quad
A=\frac{4\Lambda\sqrt{2mE_G^3}}{3\hbar}.
\tag{6.8}
$$

这里 $A$ 的单位为能量；它由式 (14.9) 取势垒高度 $U_0=E_G$、电场 $\mathcal E=(E_G+W)/(q\Lambda)$ 得到。逐项对 $I=KT_0J$ 求导：

$$
\frac{d\ln I}{dV_G}
=\underbrace{\frac{A W'}{(E_G+W)^2}}_{\text{隧穿幅度}}
+\underbrace{\frac{1}{J}
\left[
F(E_+)E_+'-F(E_-)E_-'
+\int_{E_-}^{E_+}\partial_{V_G}F\,dE
\right]}_{\text{窗口边缘、模式数与接触占据}},
\tag{6.9}
$$

其中 $W'=dW/dV_G$。若 $E_-$ 固定、$E_+'=W'$，且窄窗内 $F(E,V_G)\simeq F_0$，则 $J\simeq F_0W$，故第二项化成 $W'/W$。再用 $W'=q\alpha_T$：

$$
\boxed{\frac{d\log_{10}I}{dV_G}\simeq
\frac{q\alpha_T}{\ln10}
\left[\frac1W+\frac{A}{(E_G+W)^2}\right]},
\qquad
\boxed{S\simeq
\frac{\ln10}{q\alpha_T[1/W+A/(E_G+W)^2]}}.
\tag{6.10}
$$

**原书式 (29.3)** 印作

$$
S^{-1}=\frac{\partial\log_{10}I}{\partial\Delta\Phi}
\approx\frac{1}{\ln10}
\left\{
\underbrace{[f(E-E_p)-f(E-E_i)]}_{\text{window modulation}}
+\underbrace{\frac{4q\Lambda\sqrt{2mE_G^{3}}}
{3\hbar(E_G+\Delta\Phi)^2}}_{\text{amplitude modulation}}
\right\}.
\tag{29.3}
$$

**核对**：左边若以 $\Delta\Phi$ 求导，其单位是能量$^{-1}$；第一项费米函数差无量纲，须除以电流积分 $J$（并含边界速度）才能成为对数导数。原书紧接着给 $S\sim\Delta\Phi\ln10/q$，这实际对应 $J\propto\Delta\Phi$ 所产生的 $1/\Delta\Phi$，即 (6.10) 的第一项；若 $S$ 定义为 V/dec，还须通过 $d\Delta\Phi/dV_G=q\alpha_T$ 换元。原书式 (29.1) 指数中的显式 $q$ 与它引用的式 (14.9)、电场定义也不相容；(6.8) 采用量纲自洽的版本。上述核对只修复模型的数学表达，不改变作者“窗口开启 + 幅度增长”的论点。

### 6.3 第 5、15 章 $\rightarrow$ 石墨烯：式 (29.4)–(29.7)

第 5 章式 (5.11)、(5.13)、(5.14) 的低能 Dirac 模型给出 $H=\hbar v_F(\sigma_x k_x+\sigma_y k_y)$、$E_\pm=\pm\hbar v_F\sqrt{k_x^2+k_y^2}$，以及波函数赝自旋相位随动量方向 $\theta$ 改变。第 15 章的结界面沿 $y$ 方向平移不变，所以 $k_y$ 守恒：

$$
k_1\sin\theta_1=k_2\sin\theta_2,\qquad
k_j=\frac{|E+qV_{Gj}|}{\hbar v_F}.
\tag{6.11}
$$

当第二侧需要 $|\sin\theta_2|>1$ 时，没有传播波；由 (6.11) 得临界角 $|\sin\theta_C|=|E+qV_{G2}|/|E+qV_{G1}|$。赝自旋匹配使法向 Klein 通道保持高透射，故原书在第 29 章用遮挡角 $\theta_B$ 或第二个倾角 $\delta$ 排除它。**原书式 (29.4)–(29.5)** 为

$$
T(\theta_1,V_{G1},V_{G2})=T(\theta_1)\Theta(\theta_1-\theta_B),
\tag{29.4}
$$

$$
\sin\theta_C
=-\frac{E_V+qV_{G2}}{E_V+qV_{G1}}
=\frac{E_C+qV_{G2}}{E_C+qV_{G1}}.
\tag{29.5}
$$

对双结结构取 $\theta_C=\delta$，设 $s=\sin\delta$、$\Delta V_G=V_{G1}-V_{G2}$。分别解两条分式方程。导带侧：

$$
s(E_C+qV_{G1})=E_C+qV_{G2}
\Longrightarrow
(1-s)E_C=q(sV_{G1}-V_{G2})
\Longrightarrow
E_C=-qV_{G2}+\frac{q\Delta V_Gs}{1-s}.
\tag{6.12}
$$

价带侧：

$$
s(E_V+qV_{G1})=-(E_V+qV_{G2})
\Longrightarrow
(1+s)E_V=-q(sV_{G1}+V_{G2})
\Longrightarrow
E_V=-qV_{G2}-\frac{q\Delta V_Gs}{1+s}.
\tag{6.13}
$$

两式相减，才得到**原书式 (29.6)** 的传输禁带宽度：

$$
E_C=-qV_{G2}+\frac{q\Delta V_G\sin\delta}{1-\sin\delta},
\qquad
E_V=-qV_{G2}-\frac{q\Delta V_G\sin\delta}{1+\sin\delta},
\qquad
E_G^{(\mathrm{trans})}=E_C-E_V
=q\Delta V_G\frac{2\sin\delta}{\cos^2\delta}.
\tag{29.6}
$$

原书将两条带边合写为 $E_{C,V}$；这里展开成两行以消除上下符号的配对歧义。为得到摆幅，再固定 $V_{G1}$，对 $V_{G2}$ 求导：

$$
\frac{dE_C}{dV_{G2}}=-\frac{q}{1-s},\qquad
\frac{dE_V}{dV_{G2}}=-\frac{q}{1+s}.
\tag{6.14}
$$

若某一边缘的电流在局部由 $I\propto\exp[-\beta(E_{\rm edge}-\mu)]$ 近似，则 $|d\log_{10}I/dV_{G2}|=\beta|dE_{\rm edge}/dV_{G2}|/\ln10$。于是**原书式 (29.7)** 的两支为

$$
S_C=\frac{k_BT\ln10}{q}(1-\sin\delta),
\qquad
S_V=\frac{k_BT\ln10}{q}(1+\sin\delta).
\tag{29.7}
$$

这是局部边缘斜率，并非整个传输曲线都维持同一摆幅。$\delta\to0$ 时两支均回到 $S_0$；倾角增大时一侧陡化、另一侧变缓。角度随机化和边缘散射会填充理想的传输禁带。

### 6.4 第 19 章 $\rightarrow$ 纳米机械继电器：式 (29.8)–(29.14)

先把原书回引但在第 29 章没有重印的势能写全。第 19 章式 (19.3)–(19.4) 将弯曲、范德瓦耳斯黏附、偶极及电容耦合相加：

$$
U(\theta,V_G)=U_0(\theta)+U_{\mathrm{VDW}}(\theta)
+U_{\mathrm{dip}}(\theta,V_G)+U_{\mathrm{cap}}(\theta,V_G),
\tag{19.3}
$$

$$
\begin{aligned}
U_0(\theta)&\simeq\frac12U_0^{\mathrm{Bend}}\theta^2,\\
U_{\mathrm{VDW}}(\theta)
&=4\epsilon\left[\left(\frac{\sigma}{t_{\mathrm{air}}(\theta)}\right)^{12}
-\left(\frac{\sigma}{t_{\mathrm{air}}(\theta)}\right)^6\right],\\
U_{\mathrm{dip}}(\theta,V_G)
&=-\mu\,\frac{\epsilon_{\mathrm{air}}V_G\sin\theta}{t_{\mathrm{air}}(\theta)},\\
U_{\mathrm{cap}}(\theta,V_G)
&=-\frac12\frac{\epsilon_{\mathrm{air}}A}{t_{\mathrm{air}}(\theta)}V_G^2,
\qquad t_{\mathrm{air}}(\theta)=h-L\sin\theta .
\end{aligned}
\tag{19.4}
$$

原书后续近似式 (19.6) 把范德瓦耳斯井附近改成抛物线、取小角度与 $h\simeq L\theta_0$：

$$
U(\theta,V_G)\simeq
\frac12U_0^{\mathrm{Bend}}\theta^2
+\frac12k_{\mathrm{VDW}}(\theta-\theta_0)^2
-\frac{\mu V_G\theta}{L(\theta_0-\theta)}
-\frac{\epsilon_{\mathrm{air}}AV_G^2}{2L(\theta_0-\theta)}.
\tag{19.6}
$$

这里第 19 章式 (19.4) 中偶极矩与场的 $\epsilon_{\mathrm{air}}$ 记号，在式 (19.6) 已吸收到书中采用的有效 $\mu$ 定义；下面对 (19.6) 求导，避免两种 $\mu$ 混用。设 $x=\theta_0-\theta$、$a=U_0^{\mathrm{Bend}}+k_{\mathrm{VDW}}$、$k=k_{\mathrm{VDW}}$。由于

$$
\frac{d}{d\theta}\frac{\theta}{\theta_0-\theta}
=\frac{\theta_0}{x^2},\qquad
\frac{d}{d\theta}\frac1{\theta_0-\theta}=\frac1{x^2},
\tag{6.15}
$$

最可能的角度 $\theta^*$ 满足 $U_\theta=0$，即**原书式 (19.7)**：

$$
a\theta^*-k\theta_0
=\frac{2\mu V_G\theta_0+\epsilon_{\mathrm{air}}AV_G^2}
{2L(\theta_0-\theta^*)^2}.
\tag{19.7}
$$

再对角度求一次导数，得到曲率

$$
U_{\theta\theta}
=a-\frac{2\mu V_G\theta_0+\epsilon_{\mathrm{air}}AV_G^2}
{L(\theta_0-\theta)^3}.
\tag{6.16}
$$

原书式 (19.5) 的失稳条件是 $U_\theta=U_{\theta\theta}=0$。先用 (19.7) 消去 (6.16) 的电压组合：

$$
U_{\theta\theta}(\theta^*,V_G)
=a-\frac{2(a\theta^*-k\theta_0)}{\theta_0-\theta^*}
=\frac{3a(\theta_{\mathrm{destab}}^*-\theta^*)}{\theta_0-\theta^*},
\tag{6.17}
$$

其中

$$
\theta_{\mathrm{destab}}^*
=\frac{U_0^{\mathrm{Bend}}+3k_{\mathrm{VDW}}}
{3(U_0^{\mathrm{Bend}}+k_{\mathrm{VDW}})}\theta_0 .
\tag{19.8}
$$

这一步把“临界点在哪里”明确推出来：当 $\theta^*\to\theta_{\mathrm{destab}}^*$ 时，局部势能井曲率趋零。

第 19 章式 (19.1) 的构型平均可用 $\langle\bar T(E,\theta)\rangle_\theta$ 表示，其中

$$
\langle X\rangle_\theta
=\frac{\int d\theta\,X(\theta)e^{-\beta U(\theta,V_G)}}
{\int d\theta\,e^{-\beta U(\theta,V_G)}}.
\tag{6.18}
$$

第 29 章将此代回热卷积式，对栅压求导。**原书式 (29.8)** 是积的求导法则：

$$
\frac{\partial I}{\partial V_G}
=\frac{q}{h}\int_{\mu_1}^{\mu_2}dE\,M(E)
\left[
\frac{\partial\bar T}{\partial V_G}\otimes F_T
+\bar T\otimes\frac{\partial F_T}{\partial V_G}
\right].
\tag{29.8}
$$

这里书中仍采用式 (28.2) 的接触编号。第二项是费米热尾随能带相对移动；第一项是机械角度改变隧穿间隙。若构型分布窄，可取 $\bar T(E,\theta^*)\propto e^{-2\kappa t_{\mathrm{air}}(\theta^*)}$，故

$$
\frac{\partial\ln\bar T}{\partial V_G}
=-2\kappa\frac{dt_{\mathrm{air}}}{d\theta^*}
\frac{d\theta^*}{dV_G}
=2\kappa L\cos\theta^*\frac{d\theta^*}{dV_G}
\simeq2\kappa L\frac{d\theta^*}{dV_G}.
\tag{6.19}
$$

**原书式 (29.9)–(29.10)** 在理想栅控、小角度近似下写成

$$
\bar g_m=\frac{\partial\ln I}{\partial V_G}
=\underbrace{\beta}_{\bar g_m^{\mathrm{el}}}
+\underbrace{2\kappa L\frac{d\theta^*}{dV_G}}_{\bar g_m^{\mathrm{conf}}},
\tag{29.9}
$$

$$
\boxed{S^{-1}=S_{\mathrm{el}}^{-1}+S_{\mathrm{conf}}^{-1}}.
\tag{29.10}
$$

**核对**：在 $V_G$ 用伏特、$\beta=1/k_BT$ 用能量$^{-1}$ 时，式 (29.9) 电子项必须是 $q\alpha_G\beta$ 才与左边的 V$^{-1}$ 一致；若横轴取能量 $qV_G$，可写 $\beta$。另外，(29.9) 左边是自然对数导数，而 (29.10) 的 $S^{-1}$ 是十进对数导数；两者还差 $1/\ln10$。量纲清晰的组合式是

$$
S^{-1}
=\frac{1}{\ln10}
\left[
\frac{q\alpha_G}{k_BT}
+2\kappa L\cos\theta^*\frac{d\theta^*}{dV_G}
\right].
\tag{6.20}
$$

求 $d\theta^*/dV_G$ 不需猜测。由 $U_\theta(\theta^*,V_G)=0$ 隐式求导：

$$
U_{\theta\theta}\frac{d\theta^*}{dV_G}
+U_{\theta V}=0,\qquad
U_{\theta V}
=-\frac{\mu\theta_0+\epsilon_{\mathrm{air}}AV_G}
{L(\theta_0-\theta^*)^2}.
\tag{6.21}
$$

结合 (6.17) 得

$$
\boxed{\frac{d\theta^*}{dV_G}
=\frac{\mu\theta_0+\epsilon_{\mathrm{air}}AV_G}
{3aL(\theta_0-\theta^*)(\theta_{\mathrm{destab}}^*-\theta^*)}}.
\tag{6.22}
$$

由式 (19.7) 还能把分子写成

$$
\mu\theta_0+\epsilon_{\mathrm{air}}AV_G
=\sqrt{\mu^2\theta_0^2
+2\epsilon_{\mathrm{air}}AL(\theta_0-\theta^*)^2
(a\theta^*-k\theta_0)}
\tag{6.23}
$$

（取与增大栅压相应的正根）。**原书式 (29.11)** 给出的紧凑结果为

$$
\bar g_m
=\beta+
2\kappa\,
\frac{\sqrt{\mu^2\theta_0^2+U_{\mathrm{eff}}
\epsilon_{\mathrm{air}}AL}}
{3U_{\mathrm{eff}}
(\theta^*-\theta_{\mathrm{destab}}^*)
(\theta_0-\theta^*)},
\qquad
U_{\mathrm{eff}}=U_0^{\mathrm{Bend}}+k_{\mathrm{VDW}}.
\tag{29.11}
$$

由 (19.7) **直接**导出的精确小角度关系是 (6.22)–(6.23)；要变成 (29.11) 的分子，还需书中未说明的近临界近似，而原书分母的 $(\theta^*-\theta_{\mathrm{destab}}^*)$ 与稳定分支 (6.22) 的符号相反。因此不把 (29.11) 当成从 (19.7) 已经严格证明的等式。两者共同显示的机制是曲率趋零时 $d\theta^*/dV_G$ 急剧增大。

原书接着舍弃“只取 $\theta^*$”的近似，回到 (6.18)。设 $Z=\int e^{-\beta U}d\theta$，对 $\langle\bar T\rangle=Z^{-1}\int\bar T e^{-\beta U}d\theta$ 使用商法则：

$$
\begin{aligned}
\frac{d\langle\bar T\rangle}{dV_G}
&=\left\langle\frac{\partial\bar T}{\partial V_G}\right\rangle
-\beta\langle\bar T\,U_V\rangle
+\beta\langle\bar T\rangle\langle U_V\rangle,\\
\frac{d\ln\langle\bar T\rangle}{dV_G}
&=\frac{\langle\partial_{V_G}\bar T\rangle}
{\langle\bar T\rangle}
+\beta\frac{\langle\bar T\rangle\langle U_V\rangle
-\langle\bar T U_V\rangle}{\langle\bar T\rangle}.
\end{aligned}
\tag{6.24}
$$

若固定 $\theta$ 时 $\bar T$ 没有显式栅压依赖，第一项消失。**原书式 (29.12)** 正是第二项：

$$
(\bar g_m)_{\mathrm{conf}}
=\beta\left[
\frac{\langle\bar T_0\rangle\langle\partial U/\partial V_G\rangle
-\langle\bar T_0\,\partial U/\partial V_G\rangle}
{\langle\bar T_0\rangle}
\right]
\equiv\beta C.
\tag{29.12}
$$

从 (19.6) 直接对栅压求偏导，可得**原书式 (29.13)**：

$$
\frac{\partial U}{\partial V_G}
\simeq-\frac{\mu\theta+\epsilon_{\mathrm{air}}AV_G}
{L(\theta_0-\theta)}.
\tag{29.13}
$$

将 (29.13) 代入 (29.12)，读者就能从实际的 $U(\theta,V_G)$ 与 $\bar T(\theta)$ 积分算出有限温跨导；不再需要把失稳点形式发散当成实测结果。若扫描速度有限，概率分布不是瞬时玻尔兹曼分布；**原书式 (29.14)** 给

$$
\gamma\frac{\partial P}{\partial t}
=\frac{\partial}{\partial\theta}
\left(P\frac{\partial U(\theta,V_G)}{\partial\theta}\right)
+k_BT\frac{\partial^2P}{\partial\theta^2}.
\tag{29.14}
$$

检验其平衡解：令 $P_{\rm eq}=Z^{-1}e^{-\beta U}$，则 $\partial_\theta P_{\rm eq}=-\beta U_\theta P_{\rm eq}$，概率流 $J_\theta=-(P U_\theta+k_BT\,\partial_\theta P)/\gamma=0$，所以 $\partial_tP_{\rm eq}=0$。快扫可能滞留在亚稳井、产生拉入与拉出阈值不一致；原书图 29.5 的陡峭跳变须连同迟滞宽度一起读。

### 6.5 第 27、25 章 $\rightarrow$ Mott 开关：式 (29.15)–(29.18)

原书第 29 章将载流子减少引起的屏蔽减弱写成玩具自洽方程，**式 (29.15)** 是

$$
n=n_0\exp\!\left[\frac{qV_G-U(n)}{k_BT}\right].
\tag{29.15}
$$

取自然对数后再求导，比直接求指数更清楚：

$$
\ln\frac{n}{n_0}=\beta[qV_G-U(n)],
\quad
\frac{n'}n=\beta[q-U'(n)n'],
\quad
\left[1+\beta nU'(n)\right]\frac{n'}n=\beta q.
\tag{6.25}
$$

因此

$$
\boxed{\frac{d\ln n}{dV_G}
=\frac{\beta q}{1+\beta nU'(n)}}.
\tag{6.26}
$$

若 $I\propto n$ 且模式迁移率不另变，则

$$
\boxed{S
=\frac{k_BT\ln10}{q}\left[1+\beta nU'(n)\right]}.
\tag{6.27}
$$

若 $I=q\,n\,\mu(n,V_G)\mathcal E A$ 这类输运式中的迁移率也变化，则必须改成 $d\ln I/dV_G=d\ln n/dV_G+d\ln\mu/dV_G$；(6.27) 不可直接套用。原书为说明 $U(n)$ 的微观来源，回引第 27 章的反自旋 Hartree 项，写出**式 (29.16)–(29.17)**：

$$
G_\sigma(E)\approx
\frac{1}{E-\epsilon_\sigma-U(n)n_{\bar\sigma}-\Sigma_\sigma(E)},
\tag{29.16}
$$

$$
n_\sigma=\int_{-\infty}^{\infty}D_\sigma(E)f(E-E_F)\,dE,
\qquad
D_\sigma(E)=-\frac{1}{\pi}\operatorname{Im}G_\sigma(E).
\tag{29.17}
$$

$\Sigma_\sigma$ 表示与环境或相邻位点耦合带来的自能；虚部给展宽，实部给能级位移。式 (29.16) 的分母含待求的 $n_{\bar\sigma}$；式 (29.17) 又从该 $G_\sigma$ 计算占据，因此两式必须迭代自洽，而非先给定一个固定带隙。原书的屏蔽模型为**式 (29.18)**：

$$
U(n)=\frac{U_0}{1+a_0^2\kappa(n)^2},
\qquad
\kappa(n)=(3\pi^2n)^{1/3}.
\tag{29.18}
$$

将 $\kappa^2=(3\pi^2)^{2/3}n^{2/3}$ 代入，令 $b=a_0^2(3\pi^2)^{2/3}$：

$$
U(n)=\frac{U_0}{1+bn^{2/3}},
\qquad
U'(n)=-\frac{2U_0b}{3}
\frac{n^{-1/3}}{(1+bn^{2/3})^2},
\qquad
nU'(n)=-\frac{2U_0}{3}
\frac{bn^{2/3}}{(1+bn^{2/3})^2}<0.
\tag{6.28}
$$

所以屏蔽反馈使 (6.27) 小于普通热尾斜率，只要处于 $1+\beta nU'(n)>0$ 的稳定单值分支。等号处，隐函数定理失效，可能出现多解或跳变；若括号为负，不能把它解释为“负的亚阈值摆幅”。对完整器件仍须处理相变路径、载流子迁移率、散射、自热和迟滞。

第 25 章式 (25.33)–(25.34) 给另一条关联路径：电子关联令准粒子谱权重与带宽收窄。原书先用变分双占据 $d$ 写能量

$$
\frac{E(d)}N=-8d(1-2d)\epsilon_0+Ud,
\qquad
\frac{d}{dd}\frac{E(d)}N=-8\epsilon_0+32\epsilon_0d+U=0,
\tag{25.33}
$$

故 $d^*=(8\epsilon_0-U)/(32\epsilon_0)$，临界值 $U_c=8\epsilon_0$。其跳跃重整化与有效质量为

$$
\gamma^*=1-\left(\frac{U}{U_c}\right)^2,
\qquad
\frac{m^*}{m}=\frac{1}{\gamma^*}
=\frac{1}{1-(U/U_c)^2}.
\tag{25.34}
$$

**核对**：第 29 章页 468 正文印 $m^*/m=(1-U/U_c)^2$，它趋近 $U_c$ 时趋零，与“有效质量增加”的同一句话及式 (25.34) 都冲突。这里保留原书页 468 的印式作为勘误记录，但后续物理解释采用第 25 章实际推得的质量比。第 29 章的另一种 Mott 图景是谱重从费米能附近消失、Hubbard 带分裂；它与“有效质量增大而共振峰变窄”的 Brinkman–Rice 图景相关，却不是同一个公式能完全描述的现象。

## 7. 一张表串起全书这一段的行文逻辑

| 位置 | 被栅压改变的量 | 对 $d\ln I/dV_G$ 的新增作用 | 必须检查的条件 |
| --- | --- | --- | --- |
| 普通 MOSFET；§28.3 | 势垒位置 | 仅 $q\alpha_G/k_BT$ | 非简并热注入、良好栅控 |
| TFET；§29.1 | 带间隧穿能窗及幅度 | 能窗边界项 + WKB 幅度项 | ON 电流、带尾/陷阱、有限电流区间 |
| 石墨烯角度滤波；§29.2 | 可传播角度/透射禁带 | 禁带边缘的栅压“放大” | 法向 Klein 通道确被挡住；边缘散射 |
| 机械继电器/离子通道；§29.3 | 隧穿间隙与构型 | $\partial\ln\bar T/\partial\theta\cdot d\theta/dV_G$ 或涨落协方差 | 热涨落、速度、黏附、迟滞 |
| Mott/关联开关；§29.4 | 屏蔽、有效带隙与带宽 | 密度与相互作用自洽正反馈 | 稳定分支、共存相、迁移率及热效应 |

作者的顺序并非罗列材料：**第 12 章建立电流积分 → 第 18 章说明栅如何移动能级 → 第 28 章得到热发射摆幅并指出应改变透射谱 → 第 29 章逐一改变透射窗、禁带、幅度与关联带结构。**式 (H) 是把这些例子放在同一框架中阅读的总式。

## 8. 读书时应保留的三个区分

1. **局部摆幅与可用的电压范围**：$S$ 是 $I\!\! -\! V_G$ 曲线在一点的微分斜率。逻辑器件还需要足够大的 ON/OFF 比、ON 电流、增益、速度及低迟滞。TFET 的 $W\to0$ 理想斜率和机械失稳点的形式发散，都不自动满足这些要求。
2. **热尾限制与温度无关的隧穿**：单个隧穿几率本身可弱依赖温度，但实际电流仍包含接触占据、散射、陷阱和热涨落。说“隧穿打破玻尔兹曼限制”，指栅控透射谱提供了超出刚性势垒平移的机制。
3. **模型公式与实验事实**：第 29 章开头明确把这些方案作为理论工具的案例研究；书中对器件可行性与取舍保持谨慎。这里的补全推导展示每种机制**如何可能**降低局部 $S$，没有把示意模型当作已验证的通用器件性能。

## 来源定位

- Avik Ghosh, *Nanoelectronics: A Molecular View*, World Scientific, 2016/2017。使用用户提供的 524 页扫描本；正文无可提取文本层，以上公式与页码由对应页面图像核对。
- 核心页：§28.3–28.4，印刷页 451–452，式 (28.2)–(28.4)；§29.1–29.4，印刷页 453–468，式 (29.1)–(29.18)。
- 回读页：§2.1、§2.6（页 13–22）；§5.4（页 70–73）；§12.1–12.2（页 171–175）；§14.1（页 195–202）；§15.3（页 216–221）；§18.4、§18.6–18.7（页 268–275）；§19.1（页 279–285）；§25.6（页 400–402）；§27.3（页 424–425）。

| 对照内容 | 书内页码 | 扫描 PDF 页码 |
| --- | ---: | ---: |
| 玻尔兹曼限制与额外栅控项，式 (28.2)–(28.4) | 451–452 | 474–475 |
| TFET，式 (29.1)–(29.3) | 454–456 | 477–479 |
| 石墨烯角度滤波，式 (29.4)–(29.7) | 459 | 482 |
| 机械构型与有限温平均，式 (29.8)–(29.14) | 460–465 | 483–488 |
| Mott 自洽模型，式 (29.15)–(29.18) | 466–467 | 489–490 |
| 回读机械势能与失稳条件，式 (19.3)–(19.8) | 283–285 | 306–308 |
