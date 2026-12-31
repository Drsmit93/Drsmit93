[← Portfolio](../README.md)

<h1>03 / Network services
and remote access</h1>
<p><strong>Status:</strong> Built / used · <strong>Domains:</strong>
DNS, private connectivity, Linux</p>
<h2>Goal</h2>
<p>Extend the home lab beyond a standalone server by using DNS filtering
and private remote connectivity.</p>
<table>
<thead>
<tr>
<th>Component</th>
<th>Role</th>
</tr>
</thead>
<tbody>
<tr>
<td>Raspberry Pi</td>
<td>Small Linux platform used in the lab</td>
</tr>
<tr>
<td>Pi-hole</td>
<td>DNS filtering</td>
</tr>
<tr>
<td>Tailscale</td>
<td>Private connectivity / remote access</td>
</tr>
</tbody>
</table>
<h2>Design</h2>
<ul>
<li>Pi-hole handles DNS filtering in the lab.</li>
<li>Tailscale provides private connectivity for remote access rather
than relying on a documented public port-forwarding configuration.</li>
<li>Services are accessed only through paths appropriate to their
intended use. This portfolio intentionally omits live device names, IP
addresses, authentication settings and access rules.</li>
</ul>
<img alt="Logical lab diagram" src="../assets/lab-topology.svg">

<h2>Archived hardware photograph</h2>
<p>A Raspberry Pi 3 Model B+ from my earlier equipment inventory, with a heatsink and metal enclosure. The exact board currently hosting Pi-hole is not asserted from this photo.</p>
<p align="center"><img src="../assets/raspberry-pi-3b-plus.jpg" width="660" alt="Original Raspberry Pi 3 B+ hardware photograph"></p>
<h2>Historical case: SSH connectivity across Windows, WSL2 and Tailscale</h2>
<p>During a separate remote Linux worker experiment, the Ubuntu WSL2 OpenSSH service was enabled and active, yet a TCP connection through the host's Tailscale network failed. A successful overlay-network ping did not establish that the application port was reachable.</p>
<p align="center"><img src="../assets/historical-network-triage.png" width="850" alt="Archived WSL2 SSH service status and successful ping with failed TCP connection, addresses removed"></p>
<table><thead><tr><th>Layer</th><th>Observed evidence</th></tr></thead><tbody><tr><td>Linux service</td><td>OpenSSH service active; configuration pre-check succeeded.</td></tr><tr><td>Overlay connectivity</td><td>Tailscale ping succeeded.</td></tr><tr><td>Transport</td><td>TCP connection test failed.</td></tr><tr><td>Next investigation</td><td>Check host forwarding/listening state, firewall and WSL network path separately.</td></tr></tbody></table>
<p><strong>Operational lesson:</strong> Check each layer independently before restarting services or changing configuration. ICMP reachability and TCP reachability are different tests. The archived screenshots document the isolation of the issue, not a confirmed final resolution.</p>
<h2>Skills illustrated</h2>
<ul>
<li>Understanding what DNS does and how DNS failures can affect
application connectivity.</li>
<li>Operating lightweight network services on Linux.</li>
<li>Understanding the role of private connectivity in administering
self-hosted systems.</li>
</ul>
<h2>Next documentation steps</h2>
<p>Record the exact Pi model assigned to Pi-hole, DNS upstream/fallback
strategy, Tailscale node placement and access policies in a sanitized
diagram once verified. Capture a redacted DNS test and connectivity
check. Do not publish live network identifiers.</p>
