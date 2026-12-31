[← Portfolio](../README.md)

<h1>Lab service inventory</h1>
<p>This is a confirmed <strong>service-level</strong> inventory, not a
live export of all containers. The precise guest/container placement,
images, tags, volumes, and network configuration should be filled from a
sanitized export.</p>
<table>
<thead>
<tr>
<th>Layer</th>
<th>Tool/service</th>
<th>Purpose</th>
<th>Notes</th>
</tr>
</thead>
<tbody>
<tr>
<td>Host</td>
<td>Proxmox VE</td>
<td>Virtualization</td>
<td>NUCbox N150</td>
</tr>
<tr>
<td>Storage</td>
<td>OpenMediaVault</td>
<td>NAS and storage pooling</td>
<td>Exact pool implementation to document</td>
</tr>
<tr>
<td>File access</td>
<td>SMB</td>
<td>Local file sharing</td>
<td>Share names/paths omitted</td>
</tr>
<tr>
<td>Containers</td>
<td>Docker</td>
<td>Application environment</td>
<td>Container list not yet exported</td>
</tr>
<tr>
<td>Photos</td>
<td>Immich</td>
<td>Photo/video library</td>
<td>Service confirmed</td>
</tr>
<tr>
<td>Media</td>
<td>Plex</td>
<td>Media library and streaming</td>
<td>Service confirmed</td>
</tr>
<tr>
<td>Books</td>
<td>Calibre</td>
<td>E-book library</td>
<td>Service confirmed; exact variant not established</td>
</tr>
<tr>
<td>Network</td>
<td>Pi-hole</td>
<td>DNS filtering</td>
<td>Raspberry Pi context</td>
</tr>
<tr>
<td>Network</td>
<td>Tailscale</td>
<td>Private access</td>
<td>Node placement not documented</td>
</tr>
<tr>
<td>AI</td>
<td>Open WebUI</td>
<td>Model interface</td>
<td>Historical Ryzen AI lab</td>
</tr>
<tr>
<td>AI</td>
<td>Lemonade Server</td>
<td>Local model serving</td>
<td>Historical Ryzen AI lab</td>
</tr>
<tr>
<td>AI</td>
<td>llama.cpp</td>
<td>Local model serving</td>
<td>Historical CMP 170HX experiments</td>
</tr>
<tr>
<td>AI</td>
<td>Gufo</td>
<td>Inference experiments</td>
<td>Historical AMD platform</td>
</tr>
</tbody>
</table>
<h2>Inventory collection
(read-only)</h2>
<p>If documenting the current environment, collect the following only on
hosts you own/administer. Review outputs locally before publishing;
remove internal names, addresses, mount paths, tokens and other
sensitive information.</p>
<div class="sourceCode" id="cb1"><pre class="sourceCode sh"><code class="sourceCode bash"><span id="cb1-1"><a href="#cb1-1" aria-hidden="true" tabindex="-1"></a><span class="co"># Proxmox host</span></span>
<span id="cb1-2"><a href="#cb1-2" aria-hidden="true" tabindex="-1"></a><span class="ex">qm</span> list</span>
<span id="cb1-3"><a href="#cb1-3" aria-hidden="true" tabindex="-1"></a><span class="ex">pct</span> list</span>
<span id="cb1-4"><a href="#cb1-4" aria-hidden="true" tabindex="-1"></a><span class="ex">pvesm</span> status</span>
<span id="cb1-5"><a href="#cb1-5" aria-hidden="true" tabindex="-1"></a></span>
<span id="cb1-6"><a href="#cb1-6" aria-hidden="true" tabindex="-1"></a><span class="co"># Docker host</span></span>
<span id="cb1-7"><a href="#cb1-7" aria-hidden="true" tabindex="-1"></a><span class="ex">docker</span> ps <span class="at">--format</span> <span class="st">&#39;{{.Image}}\t{{.Status}}&#39;</span></span>
<span id="cb1-8"><a href="#cb1-8" aria-hidden="true" tabindex="-1"></a></span>
<span id="cb1-9"><a href="#cb1-9" aria-hidden="true" tabindex="-1"></a><span class="co"># Linux storage inventory (excluding serial numbers)</span></span>
<span id="cb1-10"><a href="#cb1-10" aria-hidden="true" tabindex="-1"></a><span class="ex">lsblk</span> <span class="at">-o</span> NAME,SIZE,TYPE,FSTYPE</span></code></pre></div>
<p>Use the actual output to update the service list; avoid publishing
raw output automatically. No commands here change the host.</p>
