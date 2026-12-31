[← Portfolio](../README.md)

<h1>Operations notes</h1>
<p>A practical troubleshooting approach from experience with personal
infrastructure.</p>
<table>
<thead>
<tr>
<th>Layer</th>
<th>What to establish before making changes</th>
</tr>
</thead>
<tbody>
<tr>
<td>Physical</td>
<td>Power, cooling, cables, device visibility</td>
</tr>
<tr>
<td>Storage</td>
<td>Device discovery, boot/data separation, storage availability,
mounts</td>
</tr>
<tr>
<td>Virtualization</td>
<td>Guest state, host resources, network/storage dependencies</td>
</tr>
<tr>
<td>Runtime</td>
<td>Application/container status, logs and dependencies</td>
</tr>
<tr>
<td>Network</td>
<td>DNS resolution, connectivity, intended access path</td>
</tr>
<tr>
<td>GPU</td>
<td>Driver/library compatibility, backend device selection, memory and
thermal evidence</td>
</tr>
<tr>
<td>Validation</td>
<td>Confirm the intended service responds or the expected outcome is
observed</td>
</tr>
</tbody>
</table>
<h2>Case notes</h2>
<ul>
<li><strong>NAS startup dependencies:</strong> Understand the
OpenMediaVault operating sequence so storage is available before
dependent applications attempt to use it.</li>
<li><strong>AI runtime mismatch:</strong> Compare loaded kernel driver
and userspace library before replacing drivers or assuming the GPU is
faulty.</li>
<li><strong>Drive automation:</strong> Review the candidate targets
before destructive operations; retain per-device results and report
individual failures.</li>
</ul>
<h2>Publication safety</h2>
<p>This is an employer-facing portfolio. It does not include live IP
addresses, credentials, network keys, device serial numbers, customer
details, actual home media, raw logs with identifiers, or destructive
scripts. Historical experiments are distinguished from currently active
infrastructure.</p>
