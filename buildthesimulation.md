# Build the Simulation | Collecting Data for Neural Interface Research

## 利用 Build the Simulation 搜集神经接口研究数据

> **讲稿说明**　前 2 页介绍研究背景，第 3 页梳理脑机接口研究方向，随后介绍如何利用网站搜集科研数据。每段英文后附中文翻译。

## Background | Why do we need brain–computer interfaces? 为什么需要研究脑机接口？

### Slide 1　Why we need richer brain data | 为什么需要更丰富的脑活动数据？

**EN**　The human brain contains about 86 billion neurons. They form a complex network whose activity changes from moment to moment. Observing behavior alone tells us little about how these neurons work together.

**中**　人脑中约有 860 亿个神经元。它们相互连接，形成复杂的网络，网络中的活动每时每刻都在变化。仅靠观察外在行为，我们很难了解这些神经元如何协同工作。

**EN**　Richer recordings of brain activity can help advance human–computer interaction, the diagnosis and treatment of neurological disorders, and research in neurobiology. Brain–computer interfaces, or BCIs, give us a way to record neural signals and translate them into commands that computers can act on.

**中**　人机交互、神经系统疾病诊疗和神经生物学研究都需要更丰富的脑活动数据。脑机接口（BCI）让我们能够采集神经信号，并将其转化为计算机可以执行的指令。

> **参考**　[人脑神经元数量估算](https://pubmed.ncbi.nlm.nih.gov/19226510/) · [脑机接口与神经信号解码](https://www.nature.com/articles/s41586-021-03506-2)

### Slide 2　What can we learn from the brain’s efficiency? | 大脑的低功耗给我们什么启发？

**EN**　Today, large language models like GPT, Gemini, and DeepSeek are part of almost every aspect of our research, from reading papers to writing code. What we rarely see is how much energy it takes to train these models and generate all those responses.

**中**　如今，从阅读文献到编写代码，GPT、Gemini、DeepSeek 等大语言模型已经融入了我们科研工作的方方面面。但我们平时很少留意，训练这些模型、让它们回答一个又一个问题，究竟要消耗多少能量。

**EN**　The search for more energy-efficient AI has brought researchers back to a fundamental question. How does the human brain learn and process information on roughly 20 watts of power? Researchers in connectomics and brain-inspired computing study how neurons connect and communicate for clues to designing more efficient computing systems.

**中**　为了提高人工智能的能效，研究人员重新关注一个问题。人脑是如何以约 20 瓦的功耗完成学习和信息处理的？连接组学和类脑计算领域的研究人员正从神经元的连接方式和信息传递机制中寻找启发，探索如何设计更节能的计算系统。

**EN**　Both goals depend on our ability to observe brain activity in detail. How do researchers build systems that can both read signals from the brain and send information back to it?

**中**　无论是满足实际应用需求，还是理解大脑的运作原理，都需要细致地观测脑活动。那么，研究人员怎样才能构建一套既能读取脑信号、又能向大脑传递信息的系统？

> **参考**　[人脑代谢功率估算](https://pmc.ncbi.nlm.nih.gov/articles/PMC13780287/) · [类脑计算综述](https://www.nature.com/articles/s43588-026-01012-x) · [高时空分辨率与长期稳定记录](https://www.nature.com/articles/s41563-020-0679-7)

## Research directions | 脑机接口研究方向

### Slide 3　BCI research from materials to closed-loop control | 从材料到闭环控制

**EN**　Researchers working on brain–computer interfaces focus on two main areas, **neural recording** and **neural stimulation**. Recording captures signals from the brain, while stimulation modulates neural activity. A bidirectional interface supports both.

**中**　脑机接口领域的研究人员主要围绕**神经记录**和**神经刺激**两个方向开展研究。神经记录用于采集脑信号，神经刺激用于调节神经活动。双向脑机接口兼具这两种功能。

**Recording · 记录**

Materials → Electrode arrays → Readout circuits → Signal analysis → Decoding and control<br>
材料 → 电极阵列 → 读出电路 → 信号分析 → 解码与控制

**EN**　On the recording side, materials scientists develop coatings that help electrodes pick up weak signals. Device engineers arrange those electrodes into arrays. Readout circuits amplify and digitize the signals. Researchers then extract features from the data, and decoding algorithms translate those features into commands.

**中**　在记录端，材料研究人员开发有助于采集微弱信号的电极涂层，器件工程师将电极设计成阵列。读出电路将信号放大并数字化。随后，研究人员从数据中提取特征，再通过解码算法将这些特征转换为控制指令。

**Stimulation · 刺激**

Feedback encoding → Stimulation circuits → Electrode arrays → Neural response<br>
反馈信息编码 → 刺激电路 → 电极阵列 → 神经响应

**EN**　In the other direction, an algorithm converts feedback into a pattern of stimulation pulses. Circuits generate the pulses, and electrodes deliver them to neural tissue. When the system records the response and uses it to adjust the next pulse, the loop is closed.

**中**　在另一个方向上，算法把反馈信息编码为刺激脉冲序列，刺激电路产生脉冲，再通过电极作用于神经组织。系统记录神经响应，并据此调整下一次刺激，就形成了闭环。

**EN**　How do these systems work in practice? Let’s look at the devices researchers use, the signals they record, and the results they report.

**中**　这些系统在实际研究中如何工作？接下来，我们看看研究人员使用了哪些设备、记录了哪些信号，又取得了什么结果。

## Build the Simulation | 在网站上搜集科研数据

### 01　Who built the site, and what does it collect? | 网站由谁开发，收录了哪些数据？

**EN**　Build the Simulation is a public neuroengineering project. Its code is available on GitHub under the account **corbins-cryo-pod**, which made the first commit in February 2026. The project brings together information from research papers, device specifications, clinical study records, and public datasets.

**中**　Build the Simulation 是一个公开的神经工程项目。网站代码托管在 GitHub 账号 **corbins-cryo-pod** 名下，首次代码提交由该账号于 2026 年 2 月完成。网站汇集了研究论文、设备技术资料、临床研究登记信息和公开数据集。

> **署名核对**　[项目仓库](https://github.com/corbins-cryo-pod/buildthesimulation)将本站列为正式网站。[首次提交](https://github.com/corbins-cryo-pod/buildthesimulation/commit/c82c771e9ec507caa8030bd5d6821bda2fff96d8)由仓库所有者完成。另有[署名 Corbin Ping 的代码贡献](https://github.com/corbins-cryo-pod/buildthesimulation/commit/b3c31be0ef0c9451c6f50d1bf05528647d3f1437)。现有公开资料不足以确认创办者的真实姓名或所属机构。

**EN**　The device catalog lists 153 records, including different versions of some devices. The directory covers 94 companies and laboratories. The Applications section contains 96 entries on research studies and clinical programs. Several entries can refer to the same group of participants.

**中**　设备目录收录了 153 条记录，其中包括部分设备的不同版本。机构名录涵盖 94 家企业和实验室。应用栏目有 96 条研究与临床项目记录，其中多条记录可能涉及同一组参与者。

**EN**　These sections are linked. Starting from a study, we can find the hardware that researchers used, the team behind the work, and the original publication. Some device pages also show excerpts from experiments and link to the datasets released by the research teams.

**中**　各个栏目相互关联。从一项研究出发，可以找到实验所用的硬件、开展研究的团队和原始论文。部分设备页面还展示了实测记录片段，并链接到研究团队发布的数据集。

**EN**　The fourth section, Simulations, lets us explore computer models of neural activity and devices. Its outputs are synthetic. For measured signals, we can go to Devices and select **Has measured recordings**.

**中**　第四个栏目 Simulations 提供神经活动和器件的计算模型，输出的是仿真数据。要查找实测信号，可以进入 Devices，勾选 **Has measured recordings**。

> **目录统计**　[Devices](https://buildthesimulation.com/devices/) 将 153 条记录归为 138 张展示卡片。[Companies & Labs](https://buildthesimulation.com/companies/) 按机构计数，[Applications](https://buildthesimulation.com/applications/) 按应用页面计数。以上为本次查阅时的页面数值，会随网站更新而变化。另见[仿真目录](https://buildthesimulation.com/simulations/)和[含实测记录的设备](https://buildthesimulation.com/devices/?recordings=1)。

### 02　Searching and exporting records | 检索与导出条目

**EN**　There are two ways to start a search. If we already know a device name, an organization, or an application, we can use the search box on the homepage. The keyboard shortcut is Control K on Windows, or Command K on a Mac. A keyword such as Neuropixels brings us to a particular device family. A broader term like speech decoding helps us find studies on a topic.

**中**　检索有两种起点。如果已经知道设备名称、机构名称或应用方向，就可以使用首页搜索框。Windows 上的快捷键是 Ctrl + K，Mac 上是 Command + K。输入 Neuropixels 这样的关键词，可以找到特定设备系列。输入 speech decoding，也就是语音解码，则可以查找同一主题下的研究。

**EN**　The second option is to start from a catalog and apply filters. In Devices, we can select an anatomical region such as the cortex, a peripheral nerve, or the retina. We can then narrow the list by interface type. For example, the ECoG filter selects devices for electrocorticography, a technique for recording electrical activity from the surface of the brain.

**中**　第二种方法是进入目录后使用筛选器。在 Devices 中，可以先选取皮层、周围神经或视网膜等解剖部位，再按接口类型缩小范围。例如，选择 ECoG 可以筛出用于皮层脑电记录的设备。这类技术从大脑表面记录电活动。

**EN**　Other filters describe the function and physical form of the device. We can select recording, stimulation, or both, and look for designs such as thin films, probes, or microwires. Once we have a suitable list, the Export results CSV button saves the search results in a format that we can open in Excel.

**中**　其他筛选条件包括设备功能和结构形式。可以选择记录、刺激或双向功能，也可以查找薄膜、探针、微丝等结构。得到合适的列表后，点击 Export results CSV，就能把检索结果保存为可在 Excel 中打开的文件。

**EN**　Applications has its own filters and CSV export. Here we can search by study, device, organization, or stage of evidence. The two exports serve different purposes. The device list is a starting point for comparing hardware. The application list helps us locate the studies that used it.

**中**　Applications 也有筛选和 CSV 导出功能。可以按研究、设备、机构或证据阶段检索。两份导出结果的用途不同。设备列表适合用来整理硬件对比表，应用列表有助于找到使用这些设备的研究。

> **网页**　[Devices 筛选与导出](https://buildthesimulation.com/devices/) · [Applications 筛选与导出](https://buildthesimulation.com/applications/)

### 03　Collecting device specifications | 搜集设备技术参数

**EN**　Let’s look more closely at a device record. The Neuropixels 1.0 page includes the geometry of the probe, the layout of the recording sites, the number of channels, and the sampling rates. It also lists related versions and gives references for the specifications. The version matters because several probes share the Neuropixels name.

**中**　我们具体看一条设备记录。Neuropixels 1.0 页面列出了探针几何尺寸、记录位点布局、通道数和采样率，还列出了相关型号和参数来源。Neuropixels 这个名称对应多款探针，因此搜集数据时需要注明版本。

**EN**　For Neuropixels 1.0, the catalog lists 960 physical recording sites. The electronics can record from 384 selected sites at the same time. The first number describes the positions available along the probe. The second tells us how many signals we can acquire simultaneously. In a comparison table, these numbers belong in separate columns.

**中**　以 Neuropixels 1.0 为例，目录列出了 960 个物理记录位点，电子系统可以同时记录其中选定的 384 个位点。前一个数字描述探针上有哪些位置可供选择，后一个数字说明能同时采集多少路信号。在对比表中，这两个数字应该分列记录。

**EN**　The page also lists two sampling rates. The action potential band is sampled at thirty kilohertz, and the local field potential band at two point five kilohertz. If we enter only the higher value, we lose an important part of the specification. A useful table keeps the signal type, numerical value, and unit together.

**中**　页面还列出了两种采样率。动作电位频段的采样率是 30 kHz，局部场电位频段的采样率是 2.5 kHz。如果只记录较高的数值，就会遗漏重要信息。因此整理表格时，要把信号类型、数值和单位放在一起。

**EN**　A second example is BISC, a wireless device placed beneath the dura, the membrane that covers the brain. Its device page lists 65,536 electrodes and up to 1,024 simultaneous recording channels. Figure 3 of the original paper describes a motor cortex experiment that used 256 channels to study movement in a nonhuman primate.

**中**　第二个例子是 BISC，这是一种置于硬脑膜下的无线设备。设备页面列出 65,536 个电极，最多可同时记录 1,024 路信号。原论文图 3 介绍的运动皮层实验则使用了 256 个通道，研究非人灵长类动物的运动。

**EN**　This gives us a third number to collect, the number of channels actually used in a particular experiment. We can find the hardware limits on the device page and check the experimental settings in the methods or figure captions. Keeping all three numbers makes the table useful for both hardware comparisons and literature reviews.

**中**　由此还需要记录第三个数字，即具体实验实际使用的通道数。硬件上限可以在设备页面查找，实验配置则可以在论文方法部分或图注中核对。保留这三个数字，整理出的表格就能同时用于硬件对比和文献综述。

**EN**　The same approach applies to dimensions. For example, the Neuropixels page gives a spacing of sixteen micrometers between column positions and twenty micrometers between rows. In the catalog, this spacing is called pitch. Recording both directions preserves the geometry of the layout, especially when we compare devices with different arrangements of contacts.

**中**　整理尺寸时也可以采用同样的方法。例如，Neuropixels 页面列出的列间距是 16 微米，行间距是 20 微米。目录中把这种中心间距称为 pitch。把两个方向的间距都记录下来，有助于保留阵列布局的几何信息，尤其适用于比较接触点排列方式不同的设备。

> **设备与原文**　[Neuropixels 1.0 参数页](https://buildthesimulation.com/devices/04-neuropixels-probe/) · [Jun 等，Nature，2017](https://www.nature.com/articles/nature24636) · [BISC 参数页](https://buildthesimulation.com/devices/73-bisc-wireless-subdural-cmos-array/) · [Jung 等，Nature Electronics，2025，图 3](https://www.nature.com/articles/s41928-025-01509-9)

### 04　Finding research groups and publications | 查找研究团队与论文

**EN**　The Companies & Labs section is useful when we want to know which groups are active in a research area. It offers a directory and a map. We can filter organizations by region, technology, organization type, and stage of development. This gives us a list of names to use in a more detailed literature search.

**中**　如果想了解某个研究方向有哪些活跃团队，可以使用 Companies & Labs。这个栏目提供列表和地图两种视图，可以按地区、技术方向、机构类型和研发阶段筛选。得到的机构名单可以用于进一步检索文献。

**EN**　The directory uses short codes to summarize its records. The letters C and L distinguish companies from laboratories. The numbers run from zero to four, covering concepts, bench tests, animal studies, human studies, and clinical products. The site explains these categories and provides a separate field for regulatory information.

**中**　目录使用简短代码概括条目。字母 C 和 L 分别表示企业和实验室。数字从 0 到 4，依次对应概念、台架测试、动物研究、人体研究和临床产品。网站解释了这些分类的含义，并另列监管信息。

**EN**　For example, the Stanford profile identifies the Neural Prosthetics Translational Laboratory and describes its work on communication through brain–computer interfaces. It includes links to the laboratory and references on handwriting and speech decoding. These links give us the full group name, a set of research topics, and a starting list of publications.

**中**　例如，斯坦福大学的介绍页列出了神经假体转化实验室，介绍了该团队利用脑机接口实现交流的研究。页面提供实验室链接，以及手写和语音解码相关文献。通过这些链接，可以搜集团队全称、研究主题和初步文献清单。

**EN**　When collecting this information, it helps to separate the organization that developed the hardware from the group that used it in a study. The homepage explains how devices and applications are grouped. A research collaboration can connect several organizations to the same study, so each paper only needs one entry in our publication list.

**中**　整理时，可以将硬件开发机构与使用设备开展研究的团队分开记录。首页解释了设备和应用的归类方式。一项合作研究可能关联多个机构，因此整理文献清单时，同一篇论文只需保留一条记录。

> **网页**　[企业与实验室目录](https://buildthesimulation.com/companies/) · [斯坦福大学研究团队与文献索引](https://buildthesimulation.com/companies/21-stanford-neural-engineering-bci-ecosystem-lab-brief/) · [首页归类说明](https://buildthesimulation.com/)

### 05　Extracting results from studies | 提取研究结果

**EN**　The Applications section organizes information around individual studies and research programs. An entry typically describes the task, the participants or animal model, the device, and the main findings. The source link takes us to the corresponding publication or study record. Two examples from communication research show how much detail we can collect.

**中**　Applications 围绕具体研究和科研项目组织信息。条目通常介绍实验任务、参与者或动物模型、使用的设备和主要结果。通过来源链接可以找到相应的论文或研究记录。下面用两个交流功能相关的研究说明可以搜集到哪些信息。

**EN**　The first example is the 2021 handwriting study by Willett and colleagues. One participant attempted to write by hand while the research team recorded activity from two microelectrode arrays in the motor cortex. The system converted the activity into text. The team reported a typing speed of ninety characters per minute and an online accuracy of ninety-four point one percent before automatic correction.

**中**　第一个例子是 Willett 等人在 2021 年发表的手写解码研究。一名参与者尝试用手书写，研究团队用运动皮层中的两块微电极阵列记录神经活动。系统将这些活动转换为文字。论文报告的输入速度为每分钟 90 个字符，自动纠错前的在线准确率为 94.1%。

**EN**　The same study also reported accuracy above ninety-nine percent after offline correction. Both numbers belong in a review of the paper, with a label for how each was obtained. The online value describes performance during the task. The offline value includes an additional step that corrected the text afterward.

**中**　同一项研究还报告，离线纠错后准确率超过 99%。整理文献时，可以保留两个数字，并标明各自的获取条件。在线数值反映执行任务时的表现，离线数值则包含事后对文本进行纠错的步骤。

**EN**　The second example is a speech decoding study published in 2023. The authors reported a rate of sixty-two words per minute. The word error rate was nine point one percent with a vocabulary of fifty words and twenty-three point eight percent with a vocabulary of one hundred and twenty-five thousand words. Here, vocabulary size is essential for interpreting the error rate.

**中**　第二个例子是 2023 年发表的一项语音解码研究。作者报告的速度为每分钟 62 个单词。词表规模为 50 个单词时，词错误率为 9.1%。词表扩大到 125,000 个单词时，词错误率为 23.8%。这里，词表规模是理解错误率的关键信息。

**EN**　These examples also explain why a spreadsheet needs a column for units. The handwriting study counts characters per minute. The speech study counts words per minute. We can include both in a review of communication systems, but comparing the two speeds directly would mix different measures.

**中**　以上例子也说明，电子表格需要单列单位。手写研究统计每分钟的字符数，语音研究统计每分钟的单词数。两项研究都可以纳入交流系统综述，但直接比较这两个速度就会混淆不同的度量单位。

> **案例与原文**　[手写解码条目](https://buildthesimulation.com/applications/49-handwriting-bci-willett-2021/) · [2021 年手写研究](https://www.nature.com/articles/s41586-021-03506-2) · [语音解码条目](https://buildthesimulation.com/applications/47-intracortical-speech-bci-willett-2023/) · [2023 年语音研究](https://www.nature.com/articles/s41586-023-06377-x)

### 06　Finding measured recordings | 查找设备对应的实测数据

**EN**　For signal analysis, we often need the recordings themselves. In the filtered device catalog, open a device page to see what measurements are available. Check the species, the signal type, and how the research team processed the samples before downloading the data.

**中**　做信号分析时，我们往往需要记录数据本身。在筛选后的设备目录中打开详情页，就能查看对应的实测资料。下载数据前，可以先核对物种、信号类型和研究团队已做的预处理。

**EN**　Examples include voltage traces from the mouse brain, human cortical recordings, nerve and muscle signals, and spike counts from the retina. Other entries summarize how recording quality changed over time. A voltage trace, an event count, and a published summary each support different kinds of analysis.

**中**　这里可以找到小鼠脑电压波形、人体皮层电信号、神经与肌肉信号，以及视网膜神经元放电计数。部分条目汇总了记录质量随时间的变化。电压波形、事件计数和论文中的统计结果各自适用于不同的分析。

**EN**　For example, the Utah array page shows how electrode performance changed over time. It covers 20 arrays in 14 BrainGate participants and reports electrode yield, impedance, and waveform measurements. The WIMAGINE page shows an eight-channel excerpt from a larger collection of human cortical recordings.

**中**　例如，犹他阵列页面汇总了 14 名 BrainGate 参与者使用的 20 块阵列的长期记录，包括有效电极比例、阻抗和波形统计量。WIMAGINE 页面则从一套更大的人体皮层记录数据中选取了 8 个通道的片段供浏览。

**EN**　The Neuropixels example displays voltage samples from eight neighboring channels in a mouse. We can inspect the action potential band and the local field potential band. The viewer also provides the coordinates of the recording sites. The eight channels describe the excerpt selected for the website. The full collection is available through a separate source link.

**中**　Neuropixels 示例展示了小鼠八个相邻通道的电压采样数据。可以查看动作电位频段和局部场电位频段的信号，还可以查到记录位点的坐标。八个通道是网站选取的展示范围，完整数据需通过单独的来源链接访问。

**EN**　That link leads to the International Brain Laboratory’s Brainwide Map collection in the Registry of Open Data on AWS. The recordings come from mice performing a decision-making task. The registry provides the data license, citation instructions, documentation, and links to tutorials on downloading and analyzing the data. For a research project, these resources are useful alongside the recordings.

**中**　该链接指向 AWS 开放数据注册表中的 International Brain Laboratory 脑活动图谱数据集。记录来自执行决策任务的小鼠。注册页面提供数据许可、引用说明、技术文档，以及下载与分析教程的链接。开展科研时，这些配套资料和记录数据都很有用。

**EN**　The original repository gives the license and citation instructions for each release. For example, the International Brain Laboratory shares these mouse recordings under a Creative Commons Attribution license.

**中**　具体版本的许可和引用说明可以在原始数据仓库中查到。例如，International Brain Laboratory 以知识共享署名许可发布了这批小鼠记录。

> **数据入口**　[含实测记录的设备](https://buildthesimulation.com/devices/?recordings=1) · [Neuropixels 电压片段](https://buildthesimulation.com/devices/04-neuropixels-probe/#recording-ibl-neuropixels-voltage) · [IBL 原始数据与文档](https://registry.opendata.aws/ibl-brain-wide-map/)

### 07　Two public datasets from human studies | 两个人体研究公开数据集

**EN**　For human recordings, I’ll introduce two collections linked from the site. The first is the WIMAGINE dataset on NEMAR. WIMAGINE is a wireless system that records electrical activity from above the dura. The device catalog describes a configuration with sixty-four recording electrodes per implant. The public dataset gives us the details of a specific recording study.

**中**　人体记录方面，下面介绍网站链接的两个数据集。第一个是 NEMAR 上的 WIMAGINE 数据集。WIMAGINE 是一种从硬脑膜外记录电活动的无线系统。设备目录介绍了每个植入体有 64 个记录电极的一种配置。公开数据集则提供了某项具体研究的采集信息。

**EN**　In this study, one participant performed or imagined movements of the right arm and wrist over eight sessions. The public release contains thirty-two channels of cortical activity, together with event information and data related to muscle activity. The recordings were band-pass filtered between one and two hundred and fifty hertz. The files follow the iEEG-BIDS standard for organizing intracranial recordings.

**中**　这项研究中，一名参与者在八次采集过程中实际执行或想象右臂和手腕运动。公开版本包含 32 个通道的皮层电活动、事件信息和肌肉活动相关数据。信号经过 1 至 250 Hz 的带通滤波。文件按颅内电生理数据组织标准 iEEG-BIDS 整理。

**EN**　This example shows what we gain by checking the repository. From the catalog, we know how many electrodes the implant contains. From the release description, we know how many channels are available for analysis, which movements were recorded, and what processing has already been applied. The NEMAR page also gives a version number, a download link, and a recommended citation.

**中**　这个例子说明了查阅数据仓库的价值。通过设备目录，我们知道植入体有多少个电极。通过发布说明，可以确认有多少通道可供分析、记录了哪些动作，以及数据已经做过哪些处理。NEMAR 页面还给出了版本号、下载链接和推荐引用格式。

**EN**　The second collection comes from a study of handwriting by Willett and colleagues. The Utah array page displays three short excerpts from one recording session. For each channel, the data give the number of times the signal crossed a threshold in each ten-millisecond interval. These counts describe neural activity over time. The original voltage waveform and the exact times of individual crossings are unavailable in those excerpts.

**中**　第二个数据集来自 Willett 等人的手写解码研究。犹他阵列页面展示了同一次记录中的三个短片段。对于每个通道，数据给出每 10 毫秒内信号越过阈值的次数。这些计数描述神经活动随时间的变化。片段中没有原始电压波形，也没有每次越过阈值的确切时刻。

**EN**　The linked Dryad archive covers one thousand sentences recorded over about ten point seven hours. It includes the neural data and the real-time output of the system. The archive also provides a document describing the file format and a link to the authors’ analysis code. These materials help us understand how the recorded activity was converted into text.

**中**　链接指向的 Dryad 数据集涵盖 1,000 个句子，记录总时长约为 10.7 小时。数据集包含神经活动数据和系统实时输出，还提供文件格式说明和作者的分析代码链接。这些资料有助于我们理解记录到的神经活动如何转化为文本。

> **数据入口**　[WIMAGINE 设备页](https://buildthesimulation.com/devices/07-wimagine-cea-clinatec-epidural-wireless-ecog/) · [NEMAR 数据集 nm000408](https://www.nemar.org/dataset/nm000408) · [Utah 阵列与记录片段](https://buildthesimulation.com/devices/01-utah-microelectrode-array/) · [Dryad 手写数据集](https://doi.org/10.5061/dryad.wh70rxwmv) · [作者公开代码](https://github.com/fwillett/handwritingBCI)

### 08　Organizing the data for research | 整理科研数据

**EN**　There is one more source of data on this website. Some of the simulations can generate files for download. For example, the Cortical Recording Laboratory lets us change electrode positions and noise levels, then export the simulated signals as a CSV file. These files contain computer-generated samples. We should label them as simulated data and keep them separate from experimental recordings.

**中**　网站上还有一类数据来源。部分仿真工具可以生成文件供下载。例如，皮层记录实验室允许调整电极位置和噪声水平，再把模拟信号导出为 CSV 文件。文件中的样本由计算机生成，应当标注为仿真数据，与实测记录分开保存。

**EN**　For the material we have collected, a simple way to organize it is to use three sheets in a workbook. The first sheet describes devices. Each row gives the model and version, the type of interface, the number of physical recording sites, the simultaneous channel count, and the source of the specifications.

**中**　对于搜集到的资料，一种简单的整理方式是在工作簿里建立三张表。第一张表记录设备，每行填写型号与版本、接口类型、物理记录位点数、同时记录通道数和参数来源。

**EN**　The second sheet summarizes published results. Each entry includes the paper, the task, the sample size, the outcome measure, and the conditions under which it was measured. The Applications page points out that a project overview and an individual study may cover the same participants. Checking the original publications helps us avoid counting the same group twice.

**中**　第二张表汇总已发表的研究结果。每条记录包含论文、实验任务、样本量、评价指标和测量条件。Applications 页面提醒我们，一个项目的概述和单项研究可能涉及同一批参与者。核对原文有助于避免重复统计。

**EN**　The third sheet lists downloadable datasets. The most useful fields are the signal type, available channels, recording sessions, preprocessing, file format, license, and a permanent link. This sheet tells us which data we can use for analysis and where to find the documentation later.

**中**　第三张表列出可下载的数据集。比较实用的字段包括信号类型、可用通道数、采集场次、预处理、文件格式、许可和永久链接。这张表可以帮助我们判断哪些数据适合分析，也方便日后查找说明文档。

**EN**　To summarize, Build the Simulation can save time at several stages of research. The catalogs help us find relevant devices and papers. The study pages give us results to check against the original publications. The device pages link to datasets and documentation. We can use the website to locate these resources and cite the original sources for the numbers and recordings we use. Thank you.

**中**　总的来说，Build the Simulation 可以在科研的多个环节节省时间。目录帮助我们找到相关设备和论文，研究页面提供可以回到原文核对的结果，设备详情页则带我们找到数据集和配套文档。我们可以通过网站定位资料，再针对实际使用的数值和记录引用原始来源。谢谢大家。

> **网页**　[皮层记录实验室及导出说明](https://buildthesimulation.com/simulations/cortex-slab/) · [应用条目导出与重复统计提示](https://buildthesimulation.com/applications/)

---

## 数据来源速查表 | Data source guide

以下为查阅资料，不计入讲解时间。CSV 检索结果、论文报告值和可下载的实验记录分别列出。

| 资料类型 | 可搜集的内容 | 获取入口 |
| --- | --- | --- |
| 设备与研究列表 | 按设备、接口或研究方向筛选，分别导出匹配条目 | [Devices](https://buildthesimulation.com/devices/) · [Applications](https://buildthesimulation.com/applications/) |
| 硬件参数 | Neuropixels 1.0 有 960 个可选位点，可同时记录 384 路。BISC 有 65,536 个电极，最多可同时记录 1,024 路 | [Neuropixels 1.0](https://buildthesimulation.com/devices/04-neuropixels-probe/) · [BISC 原文](https://www.nature.com/articles/s41928-025-01509-9) |
| 论文实验结果 | 手写输入速度、在线准确率、离线纠错结果，语音解码速度及不同词表下的词错误率 | [手写研究](https://www.nature.com/articles/s41586-021-03506-2) · [语音研究](https://www.nature.com/articles/s41586-023-06377-x) |
| 阵列长期性能 | 14 名参与者、20 块阵列的有效电极比例、阻抗及波形统计量 | [Utah 阵列纵向记录](https://buildthesimulation.com/devices/01-utah-microelectrode-array/#recording-braingate-longterm) |
| 小鼠神经电生理 | Neuropixels 决策任务记录、数据访问文档、分析示例 | [IBL Brainwide Map](https://registry.opendata.aws/ibl-brain-wide-map/) |
| 人体硬膜外皮层脑电 | WIMAGINE 运动执行与运动想象，1 名参与者、8 次采集、32 个通道，已做 1–250 Hz 带通滤波 | [NEMAR nm000408，v1.0.2](https://www.nemar.org/dataset/nm000408) |
| 人体手写解码 | 神经活动计数、实时输出、1,000 个句子、约 10.7 小时记录 | [Dryad 数据与说明](https://doi.org/10.5061/dryad.wh70rxwmv) · [代码](https://github.com/fwillett/handwritingBCI) |
