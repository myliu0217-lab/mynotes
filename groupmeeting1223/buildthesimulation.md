# Build the Simulation · English Speaker Notes (V3)

[Background](#slide-03-outline) · [BCI research directions](#slide-06-outline) · [Build the Simulation](#slide-10-outline)

---

## Slide 01. Build the Simulation

**Data for Neural Interface Research**

Today I’ll introduce Build the Simulation and show how we can use it to collect data for neural interface research. I’ll focus on a flexible electrocorticography array developed by Jonathan Viventi, John A. Rogers, Brian Litt and their collaborators.

We’ll trace the array’s specifications from its catalog entry back to the experimental methods in the original paper. Along the way, we’ll see why two numbers that appear under the same heading can mean very different things.

> **References** · [Build the Simulation](https://buildthesimulation.com/) · [Viventi Active-Matrix ECoG](https://buildthesimulation.com/devices/29-active-matrix-flexible-ecog-array-viventi/) · [Viventi et al., Nature Neuroscience (2011)](https://doi.org/10.1038/nn.2973)

---

## Slide 02. Outline

**Presentation overview**

I’ll begin with why we need more detailed recordings of brain activity. Then I’ll walk through the materials, circuits and algorithms involved in neural recording and stimulation. Finally, we’ll use Build the Simulation to find device specifications and check them against the original research.

---

## Slide 03. Outline

**Background**

There are two reasons to look more closely at brain activity. We want to build interfaces that can exchange information with the nervous system. We also want to understand how networks of neurons process information so efficiently. I’ll start with the first of these goals.

---

## Slide 04. Background

**The need for brain–computer interfaces**

The human brain contains about 86 billion neurons. Their connections form a complex network, and the activity of that network changes from one moment to the next. A movement is an observable outcome of this activity. Watching the movement alone tells us little about which populations of neurons were active or how their activity evolved.

The diagram follows the path from an electrode to a computer. The electrode detects electrical activity, the acquisition system converts it into a signal we can analyze, and a decoder translates patterns in that signal into a command. This is one way to build a brain–computer interface, or BCI.

More detailed recordings can help us in three areas. In human–computer interaction, we look for signals that tell us what a person intends to do. In research on the diagnosis and treatment of neurological disorders, we study how activity changes with disease and how patients respond to treatment. In neurobiology, we use recordings to investigate how populations of neurons work together.

> **References** · [Azevedo et al., Journal of Comparative Neurology (2009)](https://doi.org/10.1002/cne.21974) · [Chen et al., npj Biosensing (2026)](https://doi.org/10.1038/s44328-026-00109-7)

---

## Slide 05. Background

**Energy efficiency in the human brain**

Many of us use GPT, Gemini and DeepSeek to read papers, draft text or write code. We see the answer on the screen, but we rarely see the energy it took to produce it. Training a model consumes energy. So does inference, the computation needed to generate each new response. Those recurring energy costs are one reason researchers are exploring more efficient ways to process information.

The adult human brain uses roughly 20 watts of metabolic power. That estimate covers the whole brain, so we can’t use it to calculate the energy cost of a particular AI task. What interests us here is how a biological network manages to learn and communicate within that power budget.

The images show two complementary kinds of data from mouse visual cortex. The traces show activity over time, while the reconstructions show cells and their connections. Connectomics describes the network structure. Recordings help explain how that structure supports activity. Researchers in brain-inspired computing draw on both kinds of evidence when exploring efficient designs.

> **References** · [Samsi et al., IEEE HPEC (2023)](https://doi.org/10.1109/HPEC58863.2023.10363447) · [Nathan et al., Human Brain Mapping (2026)](https://doi.org/10.1002/hbm.70692) · [MICrONS Consortium, Nature (2025)](https://doi.org/10.1038/s41586-025-08790-w)

---

## Slide 06. Outline

**BCI research directions**

Both goals depend on our ability to measure brain activity. That brings us to two complementary directions in brain–computer interface research. Neural recording lets us extract information from brain activity. Neural stimulation lets us deliver a controlled input to the nervous system. When an interface supports both, it can use the recorded response to adjust stimulation.

---

## Slide 07. Neural recording

**Materials and devices for cortical recording**

Electrocorticography, or ECoG, measures electrical potentials at the surface of the cerebral cortex. Each contact samples activity from nearby tissue relative to a reference. With many contacts in a grid, we can study how activity differs across locations.

On the right, you can see the layers of the flexible ECoG array developed by Viventi and colleagues in collaboration with the Rogers group. The platinum-coated contacts face the tissue. Thin silicon devices and metal interconnects sit on a flexible polyimide substrate. The photographs at the bottom show how the array can fold around a support and follow the contours of the cortex.

This one device illustrates several research directions. A materials group might study impedance at the electrode surface. A device group might work on flexibility, contact size and spacing. A circuit group might integrate a buffer and a switch at each site to reduce the number of wires leaving the array.

> **References** · [Viventi et al., Nature Neuroscience (2011)](https://doi.org/10.1038/nn.2973) · [Chen et al., npj Biosensing (2026)](https://doi.org/10.1038/s44328-026-00109-7)

---

## Slide 08. Neural recording

**Readout circuits, signal analysis and decoding**

Let’s follow the signal from one of those contacts. The voltage we measure is very small. A buffer reduces the effect of the readout circuit on that voltage. The circuit amplifies the signal and converts it into digital samples. With multiplexing, several electrodes share a connection, so we also have to track which site each sample came from.

Once we have the samples, we can extract features such as the power in a frequency band or the timing of a change across electrodes. A decoder uses the relationship between those features and the user’s intent to produce a command.

These stages also describe different directions for research. A group using commercial acquisition hardware may focus on decoder accuracy. A group designing new circuits may focus on noise, power consumption or the number of channels a circuit can read. Knowing the stage helps us select the relevant measurements.

> **References** · [Fares et al., npj Biomedical Innovations (2026)](https://doi.org/10.1038/s44385-026-00074-w) · [Chen et al., npj Biosensing (2026)](https://doi.org/10.1038/s44328-026-00109-7)

---

## Slide 09. Neural stimulation

**Feedback encoding and closed-loop control**

Now let’s follow the signal in the other direction. We start with information we want to convey or a neural state we want to change. An encoding algorithm translates that goal into a pattern of pulses. The stimulation circuit generates the pulses, and the electrodes deliver them to the tissue.

The diagram shows a feedback controller. It extracts features from recorded activity, combines them into a control signal and compares that signal with thresholds. The result determines the next stimulation state. A new recording then tells the controller how the state has changed.

A system can record and stimulate without closing the loop. Feedback becomes part of the control loop when the recorded signal changes what the stimulator does next. The ECoG array in the following case study illustrates the recording side of this chain.

> **References** · [Prosky et al., Frontiers in Neuroscience (2021)](https://doi.org/10.3389/fnins.2021.762097) · [Fares et al., npj Biomedical Innovations (2026)](https://doi.org/10.1038/s44385-026-00074-w)

---

## Slide 10. Outline

**Build the Simulation**

We’re ready to look at Build the Simulation. I’ll follow the navigation bar from left to right, starting with Home and ending with Search and Light. Along the way, we’ll trace the flexible ECoG array back to the team that developed it and the experiments that established its performance.

---

## Slide 11. Build the Simulation

**Project origins and data sources**

Build the Simulation is a public neuroengineering project. Its code is available on GitHub under the account corbins-cryo-pod. That account made the first commit in February 2026. The repository identifies the account, but it doesn’t establish the owner’s personal identity.

The site combines several kinds of information. Device pages describe hardware. Laboratory profiles identify the groups that developed or studied it. Application pages describe experiments and clinical programs. Some entries also link to recordings and public datasets.

For data collection, the important feature is the connection between a number and its source. A value in a catalog can describe a physical dimension, a circuit capability or a measurement under particular conditions. We will use the source links to tell these apart.

> **References** · [Build the Simulation](https://buildthesimulation.com/) · [Project repository](https://github.com/corbins-cryo-pod/buildthesimulation) · [First commit, February 2026](https://github.com/corbins-cryo-pod/buildthesimulation/commit/c82c771e9ec507caa8030bd5d6821bda2fff96d8)

---

## Slide 12. Home

**Links between teams, devices and studies**

On the homepage, look at the three columns in the table. Reading from left to right, we can start with a company or laboratory, find a device associated with it, and follow a link to a related application when a study page is available.

An organization may appear alongside several devices, and a single device may have contributors from several institutions. The directory therefore gives us a starting point for finding a record. The author list in the linked paper is where we check who performed the work.

For the ECoG case, the name to look for in the hardware catalog is Viventi Active-Matrix ECoG. The Rogers group profile also links to this entry. I will first introduce the simulation tools, which use a different kind of data.

> **References** · [Build the Simulation](https://buildthesimulation.com/) · [Rogers Research Group profile](https://buildthesimulation.com/companies/76-northwestern-rogers-research-group/) · [Viventi Active-Matrix ECoG](https://buildthesimulation.com/devices/29-active-matrix-flexible-ecog-array-viventi/)

---

## Slide 13. Simulations

**Models of neural recording and stimulation**

The Simulations directory groups models by topic, including neural activity, tissue mechanics and device fabrication. Under stimulation and recording, two tools correspond to the research directions we just discussed. They’re called the Cortical Recording Laboratory and the Cortical Stimulation Laboratory.

In a recording model, the underlying activity generates a voltage at the modeled electrode. In a stimulation model, the electrode supplies an input and the model estimates its effect. The direction of that relationship determines which variables we change and which outputs we inspect.

These tools are useful for studying how a design choice might affect a signal. Their outputs depend on the assumptions of the model. We should keep these outputs separate from measurements reported in an experiment.

> **References** · [Simulations](https://buildthesimulation.com/simulations/) · [Cortical Recording Laboratory](https://buildthesimulation.com/simulations/cortex-slab/)

---

## Slide 14. Simulations

**Electrode position and simulated voltage**

In the Cortical Recording Laboratory, start with one contact and note the coordinates, depth and noise setting. The upper view shows the electrode relative to the simulated neurons. The lower view shows events and the voltage trace.

Now move the contact while keeping the noise and network settings fixed. As the distance changes, different neurons may contribute more strongly to the voltage. To compare the traces fairly, use equal time windows and the same vertical scale. Otherwise, a change in display gain could look like a change in the signal itself.

The raster marks modeled events. The voltage trace combines contributions at the electrode. If we export the raw CSV, we should preserve the model settings and label the file as synthetic. This laboratory is a general model and does not reproduce the 2011 ECoG experiment.

> **References** · [Cortical Recording Laboratory](https://buildthesimulation.com/simulations/cortex-slab/)

---

## Slide 15. Devices

**Finding comparable cortical recording devices**

The next section, Devices, is the hardware catalog. When I took this screenshot, it grouped 153 records into 138 cards. A single card can cover several versions of a device. Before comparing contact spacing, channel count or sampling rate, we need to open the exact configuration we want.

For our example, select ECoG under Interface Type and Recording under Directionality. If you need a signal excerpt, select Has measured recordings. For a survey of published specifications, I’d leave that filter off, because some well-documented devices have no signal viewer.

The Export results CSV button gives us a list of matching catalog records. If we want the voltage samples themselves, we need to look for a recording section or a dataset link on the device page.

> **References** · [Devices](https://buildthesimulation.com/devices/)

---

## Slide 16. Devices

**The Rogers group’s flexible ECoG array**

Here’s the device we’ve been looking for. The catalog calls it Viventi Active-Matrix ECoG. Jonathan Viventi, John A. Rogers, Brian Litt and their collaborators published this work in Nature Neuroscience in 2011. The engineering challenge was to record from many points on the cortex without running a separate wire from each contact to the external electronics.

The photograph shows the patterned electrode array. A flexible film carries the contacts and the transistors. One transistor buffers the local signal, and a second selects that site for readout. This circuitry makes the array active even though its function in this experiment was recording.

The team placed the flexible array on the cortical surface of cats in acute experiments. These experiments tell us how the array performed during those recordings. They leave the long-term stability of an implant open for further study.

> **References** · [Viventi Active-Matrix ECoG](https://buildthesimulation.com/devices/29-active-matrix-flexible-ecog-array-viventi/) · [Rogers Research Group profile](https://buildthesimulation.com/companies/76-northwestern-rogers-research-group/) · [Viventi et al., Nature Neuroscience (2011)](https://doi.org/10.1038/nn.2973)

---

## Slide 17. Devices

**Array geometry and version control**

Before copying any numbers, look at the version history in the upper screenshot. The 2011 array and the later 196-site design have separate entries. I’d save the publication year and the exact configuration alongside the specifications so that we can keep the two designs separate.

Now look at the geometry table below. The 2011 array has 18 rows and 20 columns, giving us 360 recording sites. Each square contact measures 300 micrometers on a side. The pitch is 500 micrometers. That’s the distance from the center of one contact to the center of the next.

Each site contains two transistors, one for buffering and one for switching. So the array has 720 transistors serving 360 recording sites. I’d enter those counts in separate fields and label 360 as the nominal number of sites. We’ll come back to how many actually worked in the gain test.

> **References** · [Viventi Active-Matrix ECoG](https://buildthesimulation.com/devices/29-active-matrix-flexible-ecog-array-viventi/) · [Viventi et al., Nature Neuroscience (2011)](https://doi.org/10.1038/nn.2973)

---

## Slide 18. Devices

**Multiplexing and sampling rate per electrode**

The array shares output lines across rows. Selecting one row connects its twenty sites to the twenty column outputs. The circuit then selects the next row. A complete scan must visit all eighteen rows before returning to the first site.

The row selector advances 5,000 times per second. We divide 5,000 by 18 because each site is revisited only once per full scan. That gives roughly 278 samples per second per site, close to the approximately 277 hertz per electrode reported in the paper.

The acquisition electronics took several samples during each switching interval. This oversampling helped the researchers estimate a stable voltage within that interval. It didn’t change how often the circuit returned to each electrode. So when we compare recording rates across devices, we use the reported per-electrode rate of about 277 hertz.

> **References** · [Viventi Active-Matrix ECoG](https://buildthesimulation.com/devices/29-active-matrix-flexible-ecog-array-viventi/) · [Viventi et al., Nature Neuroscience (2011)](https://doi.org/10.1038/nn.2973) · [Viventi et al., Online Methods, pp. 8–9 (PDF)](https://rogersgroup.northwestern.edu/files/2011/nneuroepilepsy.pdf)

---

## Slide 19. Devices

**Measured and estimated electrode impedance**

The impedance entry shows why it’s worth opening the methods section. The researchers measured passive test electrodes in saline at one kilohertz. Each square contact measured 250 micrometers on a side. They reported 84 kilohms for gold and 29 kilohms for platinum-coated gold.

The active array had larger contacts, 300 micrometers on a side. The authors estimated the impedance of those contacts by assuming that impedance scales inversely with area. First, divide 250 by 300 and square the result. Then multiply by 29 kilohms. That gives about 20 kilohms.

I’d keep the two platinum values in separate rows. The 29-kilohm value was measured on a passive test electrode. The 20-kilohm value was estimated for the larger active contact. For both entries, I’d record the contact size, coating and test frequency, and label each value as measured or estimated.

> **References** · [Viventi Active-Matrix ECoG](https://buildthesimulation.com/devices/29-active-matrix-flexible-ecog-array-viventi/) · [Viventi et al., Nature Neuroscience (2011)](https://doi.org/10.1038/nn.2973) · [Viventi et al., Online Methods, pp. 8–9 (PDF)](https://rogersgroup.northwestern.edu/files/2011/nneuroepilepsy.pdf)

---

## Slide 20. Devices

**Recording yield and the limits of the dataset**

Let’s return to the 360 sites. In the gain test, the team applied a common signal to the array and checked which channels responded. About 83 percent of the channels worked on the sample they tested. We can report that result for this particular array, but we can’t generalize it to every array made by the same process.

For channels that didn’t work, the authors estimated the missing signals from neighboring channels in a three-by-three window. That means a map can display a value at every grid position even when some of those positions have no independent measurement.

For our records, we would keep the nominal site count, the tested yield and the interpolation method together. The catalog entry provides specifications, figures and links to the publication. I found no downloadable raw ECoG time series on this device page. Reusing the waveforms would require a separate data source.

> **References** · [Viventi Active-Matrix ECoG](https://buildthesimulation.com/devices/29-active-matrix-flexible-ecog-array-viventi/) · [Viventi et al., Nature Neuroscience (2011)](https://doi.org/10.1038/nn.2973) · [Viventi et al., Online Methods, pp. 8–9 (PDF)](https://rogersgroup.northwestern.edu/files/2011/nneuroepilepsy.pdf)

---

## Slide 21. Companies & Labs

**Finding the laboratory behind a device**

The next section is Companies & Labs. At the time of this screenshot, the directory listed 95 organizations. We can narrow the list by technology, development stage or region, or switch to the map to see where the teams are based.

For a research device, the team associated with its design may differ from the group that recorded or analyzed the data. The laboratory profile is a useful starting point for identifying those relationships.

We can locate the Northwestern University Rogers Research Group profile and follow the link to the flexible array. The original paper then supplies the authors and affiliations for the year the device was published.

> **References** · [Companies & Labs](https://buildthesimulation.com/companies/) · [Rogers Research Group profile](https://buildthesimulation.com/companies/76-northwestern-rogers-research-group/)

---

## Slide 22. Companies & Labs

**The Rogers Research Group and its collaborators**

The current profile is titled Northwestern University, Rogers Research Group. Its section on cataloged hardware lists the 2011 flexible ECoG array. This link is useful because a search by the name of the group and a search by first author lead to the same hardware record.

For the historical affiliations, we need to go back to the paper. The 2011 collaboration included researchers from the University of Pennsylvania and the University of Illinois at Urbana-Champaign. John Rogers was at Illinois at the time.

I would record the paper as Viventi and colleagues, add the Rogers group relationship to the laboratory field, and keep the device page as a lookup link. This distinguishes the research team from the institution that currently hosts its website.

> **References** · [Rogers Research Group profile](https://buildthesimulation.com/companies/76-northwestern-rogers-research-group/) · [Viventi Active-Matrix ECoG](https://buildthesimulation.com/devices/29-active-matrix-flexible-ecog-array-viventi/) · [Viventi et al., Nature Neuroscience (2011)](https://doi.org/10.1038/nn.2973)

---

## Slide 23. Applications

**Study records and experimental outcomes**

The Applications section lets us start with the study. The directory shown here contains 97 entries covering research studies and clinical programs. We can filter them by interface type, laboratory or organization, and stage of evidence.

For each entry, collect the experimental task, equipment, population and reported result. Then follow the source link to check the design and the way the outcome was defined. A description of an ongoing program tells us what the investigators intend to study. It does not provide a completed experimental result.

The directory also explains that an overview and a component study may describe the same cohort. Before counting independent experiments, compare the study identifiers and the populations described in the original sources.

> **References** · [Applications](https://buildthesimulation.com/applications/)

---

## Slide 24. Applications

**Experimental evidence for the flexible ECoG array**

Let’s apply those same checks to the flexible ECoG array. The image on this slide comes from the device record. Its evidence section and the paper it cites describe the experiments in cats, so we can check the results there even without a separate application entry.

The team recorded sleep spindles, visual responses in individual trials, and experimentally induced seizures. By comparing the timing of voltage changes at nearby sites, they could trace how activity spread across the cortex. During induced seizures, they observed spiral waves.

For our dataset, the key finding is that the array resolved spatial patterns of cortical activity in acute recordings from cats. The seizures were induced, and the observation period was short. The study therefore leaves open whether the same patterns occur in spontaneous human epilepsy and how the array would perform as a chronic implant in humans.

> **References** · [Viventi Active-Matrix ECoG](https://buildthesimulation.com/devices/29-active-matrix-flexible-ecog-array-viventi/) · [Viventi et al., Nature Neuroscience (2011)](https://doi.org/10.1038/nn.2973)

---

## Slide 25. Search and Light

**Finding the same study by group or device name**

The Search button gives us a shortcut across the sections. In the screenshot, entering Rogers returns the laboratory profile and several devices, including Viventi Active-Matrix ECoG. Selecting the device brings us back to the same record we inspected earlier.

The last button changes the display. In dark mode it reads Light. Selecting it switches the page to a light background without changing the data.

I’ll close with three numbers from this study. The array had 360 recording sites. The team sampled each electrode at about 277 hertz. And the impedance of about 20 kilohms was an estimate for the larger contacts. Those numbers become useful for comparison when we keep each one with its device version, measurement conditions and original source.

> **References** · [Build the Simulation](https://buildthesimulation.com/) · [Rogers Research Group profile](https://buildthesimulation.com/companies/76-northwestern-rogers-research-group/) · [Viventi Active-Matrix ECoG](https://buildthesimulation.com/devices/29-active-matrix-flexible-ecog-array-viventi/) · [Viventi et al., Nature Neuroscience (2011)](https://doi.org/10.1038/nn.2973)

---

## Slide 26. Thanks for your attention!

Thank you for your attention. I’d be happy to take questions.
