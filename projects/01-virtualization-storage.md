[← Portfolio](../README.md)

<h1>01 / NUCbox virtualization &amp;
NAS</h1>
<p><strong>Status:</strong> Built · <strong>Domains:</strong>
virtualization, Linux, network storage, containers</p>
<h2>Goal</h2>
<p>Build a compact, self-hosted system for everyday personal media,
photos, videos, books and files. Use virtualization to separate the host
from storage and applications, instead of recreating the entire
environment on each change.</p>
<h2>Hardware and software</h2>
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
<td>NUCbox N150 mini PC</td>
</tr>
<tr>
<td>Hypervisor</td>
<td>Proxmox VE</td>
</tr>
<tr>
<td>Storage</td>
<td>Separate Proxmox boot drive; combined NVMe data storage (8 TB
reported at the original build)</td>
</tr>
<tr>
<td>NAS</td>
<td>OpenMediaVault</td>
</tr>
<tr>
<td>File access</td>
<td>SMB</td>
</tr>
<tr>
<td>Application environment</td>
<td>Docker</td>
</tr>
<tr>
<td>Documented services</td>
<td>Immich, Plex, Calibre library</td>
</tr>
</tbody>
</table>
<img alt="Logical architecture" src="../assets/lab-topology.svg">

<p>The illustration intentionally does not specify unsupported details
such as VM versus LXC placement, container versions, drive-level
redundancy, bridge names, or specific mount paths. The 8 TB figure
describes the reported build, not a verified current usable-capacity
figure; pooling is not the same as redundancy.</p>
<h2>Implementation</h2>
<ol type="1">
<li>Installed and learned Proxmox on the mini PC, keeping boot storage
separate from the data-storage arrangement.</li>
<li>Set up OpenMediaVault and combined data drives into a single storage
pool for personal files and media.</li>
<li>Used SMB for network file access.</li>
<li>Set up self-hosted media services and learned Docker while refining
the environment.</li>
<li>Refined the OpenMediaVault operating sequence while learning how the
virtualized storage stack and services depend on each other.</li>
</ol>
<h2>Services</h2>
<table>
<thead>
<tr>
<th>Service</th>
<th>Purpose</th>
</tr>
</thead>
<tbody>
<tr>
<td>Immich</td>
<td>Personal photo/video organization</td>
</tr>
<tr>
<td>Plex</td>
<td>Streaming media library</td>
</tr>
<tr>
<td>Calibre</td>
<td>E-book management/library</td>
</tr>
<tr>
<td>SMB</td>
<td>Access files over the network</td>
</tr>
</tbody>
</table>
<h2>What I learned</h2>
<ul>
<li>Keep the hypervisor's boot storage clearly separate from application
data.</li>
<li>Understand storage and mount dependencies before changing
application startup order.</li>
<li>Distinguish logical pooling from a backup strategy or physical
redundancy.</li>
<li>Document how services depend on storage, the network and their
runtime.</li>
</ul>
<h2>Next documentation steps</h2>
<p>Export a redacted container list and Proxmox guest inventory; record
the actual VM/LXC arrangement, storage pool technology, backup schedule,
and recovery steps. These are documentation goals, not claims about
unverified configurations.</p>
<p><a href="../inventory/services.md">Service inventory</a> · <a href="../docs/operations-notes.md">Operations notes</a></p>
