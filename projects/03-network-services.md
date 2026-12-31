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
