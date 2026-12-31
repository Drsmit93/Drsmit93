[← Portfolio](../README.md)

<h1>02 / Local AI inference lab</h1>
<p><strong>Status:</strong> Historical build and experiments ·
<strong>Domains:</strong> GPU compute, model serving, Linux,
debugging</p>
<h2>Goal</h2>
<p>Explore local AI inference on two different compute architectures,
serve models through local interfaces and investigate the hardware,
memory, runtime, driver and cooling trade-offs.</p>
<img alt="Inference lab architecture" src="../assets/inference.svg">

<h2>Hardware: historical
configuration</h2>
<table>
<thead>
<tr>
<th>Component</th>
<th>Configuration</th>
</tr>
</thead>
<tbody>
<tr>
<td>Host</td>
<td>Framework Desktop / AMD Ryzen AI Max+ 395 (Strix Halo)</td>
</tr>
<tr>
<td>System memory</td>
<td>128 GB unified memory</td>
</tr>
<tr>
<td>External accelerator</td>
<td>NVIDIA CMP 170HX, modified configuration reporting 64 GB GPU
memory</td>
</tr>
<tr>
<td>External GPU dock</td>
<td>Minisforum DEG1</td>
</tr>
<tr>
<td>OS context</td>
<td>Linux (CachyOS used in the documented troubleshooting session)</td>
</tr>
</tbody>
</table>
<p>This is a historical build. Equipment has changed since these
experiments; it is not presented as the current running inventory.</p>
<h2>Work performed</h2>
<ul>
<li>Set up local inference on the Ryzen system, including Open WebUI and
Lemonade Server.</li>
<li>Used Qwen 3.8 Flash-Next as the primary local model and experimented with Gufo on the AMD platform; also tried several model, quantization and runtime variations.</li>
<li>Used the external CMP 170HX configuration to test local inference
with 64 GB reported GPU memory.</li>
<li>Loaded a Qwen coder model via llama.cpp and tested serving through a
local model endpoint. A successful test was documented, though later
runtime issues also occurred.</li>
<li>Explored model context size, CUDA versus Vulkan device selection, quantization and memory usage. Linked OpenCode to local model endpoints and experimented with coding-agent orchestration.</li>
<li>Investigated local coding-agent orchestration with separate worker
and reviewer roles. This was an experiment; fully reliable end-to-end
delegation was not established.</li>
</ul>
<h2>Archived inference testing evidence</h2>
<p>In addition to the primary Ryzen and CMP configurations, I evaluated alternative local inference runtimes. Archived October 2026 screenshots show a FastFlowLM Qwen 3.5 2B NPU request reaching generation and returning text in server logs, and a separate Bubo custom provider configuration selecting Qwen 3.8 Flash-Next in a local chat client. These document real model-serving experiments; they do not establish that every client integration or configuration was reliable.</p>
<p align="center"><img src="../assets/historical-local-ai-evidence.png" width="660" alt="Archived NPU generation log and Qwen Flash-Next provider configuration, sanitized"></p>
<h2>External GPU hardware &amp; cooling</h2>
<p align="center"><img src="../assets/external-gpu-dock-installed.jpg" width="420" alt="Historical CMP 170HX installed on the Minisforum DEG1 dock with external power supply"></p>
<p>The CMP 170HX has a passive heatsink. In the external GPU lab I explored forced airflow using an axial fan, duct and separate fan controller. The physical cooling assembly was part of the inference hardware project, not the NUCbox cooling mount.</p>
<table><thead><tr><th>Passive accelerator heatsink</th><th>External fan and controller</th></tr></thead><tbody><tr><td><img src="../assets/gpu-passive-heatsink.jpg" width="270" alt="CMP 170HX passive heatsink"></td><td><img src="../assets/gpu-cooling-fan-controller.jpg" width="360" alt="External GPU cooling fan and controller"></td></tr></tbody></table>
<p><strong>Diagnostic checks:</strong> GPU visibility and NVML status with <code>nvidia-smi</code>, kernel driver and userspace library compatibility, PCIe link characteristics, and temperature, clock speed, utilization and power under a consistent workload. The photographs document the hardware; no thermal performance improvement is claimed without comparable measurements.</p>
<h2>Troubleshooting
case: GPU runtime instability</h2>
<p><strong>Observed:</strong> Model-serving slowdown and NVML
initialization failure. During investigation, the loaded NVIDIA kernel
driver and userspace NVML library reported different versions.</p>
<p><strong>Approach:</strong> Compare runtime and driver versions,
inspect device detection, distinguish AMD Vulkan from NVIDIA CUDA/Vulkan
backends, and consider cooling or external GPU connectivity only when
evidence supports the hypothesis.</p>
<p><strong>Lesson:</strong> Diagnose one layer at a time. A
driver/library mismatch does not by itself prove thermal throttling or a
defective GPU. Matching drivers, device visibility and steady-state
inference tests are distinct checkpoints.</p>
<p>The modified GPU configuration is documented as a historical result.
No unlock instructions, proprietary firmware, credentials, local
addresses or third-party modifications are redistributed.</p>
<h2>Reproducible benchmarking
goals</h2>
<p>For future tests, record model, quantization, context length,
inference engine, driver version, device, prompt processing rate and
generation rate separately. Do not compare unverified benchmark numbers
from different configurations as if they were personal measurements.</p>
<p><a href="../docs/operations-notes.md">Operational practices</a></p>
