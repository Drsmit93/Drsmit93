[← Portfolio](../README.md)

<h1>04 / Ubuntu
drive-processing station</h1>
<p><strong>Status:</strong> Used in an independent business ·
<strong>Domains:</strong> Linux, Bash, storage hardware, automation</p>
<h2>Problem</h2>
<p>Processing large batches of drives manually took repeated operator
actions. I wanted a consistent Ubuntu-based workflow that could identify
storage, process multiple drives, and expose individual failures.</p>
<img alt="Supervised workflow" src="../assets/drive-workflow.svg">

<h2>Implementation</h2>
<ul>
<li>NUCbox running Ubuntu; the workflow was separate from my everyday
self-hosted lab configuration.</li>
<li>Bash scripting, with Linux storage-discovery tools such as
<code>lsblk</code> and <code>findmnt</code>.</li>
<li>Technology-specific paths for NVMe, SATA SSD and HDD storage in
script versions.</li>
<li>Explicit boot and removable-drive safeguards; the supervised version
included preview and confirmation.</li>
<li>Per-drive result reporting; one version included health checks and
the supervised v2 included a limited verification step.</li>
<li>I used the workflow in batches of four and processed thousands of
drives, based on my own experience.</li>
</ul>
<p>I deployed the workflow on the dedicated NUCbox running Ubuntu, tested it against the storage hardware, and troubleshot failures during repeated drive-processing batches.</p>
<h2>Storage health and quality checks</h2>
<p>The archived automated script captured health information before and after processing each drive and stored it alongside that device's result. This is distinct from merely executing an erase command.</p>
<table><thead><tr><th>Technology</th><th>Captured indicator</th><th>Purpose</th></tr></thead><tbody><tr><td>NVMe</td><td>percentage_used</td><td>Endurance estimate</td></tr><tr><td>NVMe</td><td>media_errors</td><td>Controller-reported media/data integrity errors</td></tr><tr><td>NVMe</td><td>critical_warning</td><td>Controller health warning bits</td></tr><tr><td>SATA</td><td>SMART overall-health / SMART Health Status</td><td>Device health summary when supported</td></tr></tbody></table>
<p><strong>Read-only excerpts from the archived script:</strong></p>
<pre><code>nvme smart-log "$drive" 2&gt;/dev/null | grep -E 'percentage_used|media_errors|critical_warning'
smartctl -H "$drive" 2&gt;/dev/null | grep -E 'SMART overall-health|SMART Health Status'</code></pre>
<p>The above are health queries for an explicitly identified drive; they do not perform erasure. A missing or failed health query is not a passing result. The later supervised script also included a limited first-4-MiB readback check; this tests only a small portion of the device and is not a sanitization certificate. A robust operational process would retain timestamped per-device health and outcome data, investigate exceptions, and use a verification policy appropriate to the media and its intended disposition.</p>
<h2>Safety and boundaries</h2>
<p>The historical scripts perform destructive operations. The <a href="../scripts/wipe-station-preview.sh">read-only Bash portfolio adaptation</a> demonstrates explicit target selection, boot-disk protection and storage classification without executing erase commands. The original scripts remain private. A successful command or limited
readback is not independent proof of certified data sanitization. The
automated and supervised scripts also differ in safeguards; the
supervised preview/confirmation workflow is the one illustrated
above.</p>
<h2>What I learned</h2>
<ul>
<li>Device discovery and target selection must be explicit.</li>
<li>Failure reporting matters even when the batch itself completes.</li>
<li>Boot storage and removable media require protection.</li>
<li>A stronger production-grade workflow would include persistent per-device logs, a strict target allowlist, fail-closed boot protection, model-specific sanitization verification and independent review.</li>
</ul>
