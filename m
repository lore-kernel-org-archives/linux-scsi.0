Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.125
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797671223;
	b=C9ox5gHpv3Gwzfe1RTGlYu/qpbqI5yt3/OCNM8XbveZIehLNbpFp3BUjDkZ2QrXIoYCj
	 FZqAx57UE7gP56qRe+/1wYahgXzUdFA8LFD7AL3vEcHFkIRJvJ2qL/4TkukGrZ4qiZuY+
	 R+g0TAxR/Gbl5YQ6DqjU8u8Phkx77oOOR1wB30IAGSyX2O0WRxpINuQ2Jt83y/5I9MHsF
	 KcaeTZp+7z3dJ5LUsTAnp5+wFaSawfEWWl8EAwZ33Wq5iO4tYinPjWm4eGLcfIy/WcUPq
	 IsN7/2ThiVD45+DUUqItALaQtftO36D7FYFWx8UsXwUV5QwLmTIw9taOlYWY6o2sRsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797671223;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=wD0P20InXCe3ogo0OX4qW1cKPhiQp35PfeR+7EioY3I=;
	b=KPGYzjFGYyfXCPxHENpMQ7vScQZMnulnWHA+oYU30UrcLMXju2nYmIvA/RUNEewVQIha
	 ty3uMIGaqbreCsxRzDLVML5i8gM5dFovH/c9Xf9CiITrbpK/K0WvT7qmU8E8ezokroaQy
	 Aq1FGrWM0uWAW/WQGYcHRjdrzVCTo5Pz3fTCTiy2D79QsCrgJpLSC7heWuvujYhMz47lf
	 7zHCFm+yRMnsuXEgfVeiUKMCV1ebz6hh4YBQvEEcsuutoyZaKR3+oh8hkBVO6zOoVBa7p
	 N1psQjscFR2dm73PBn8dZ0t/QGjAXysJM073obWa+UEmM8a57LF1ZNDE9x3LG9AbckA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=l82hBdPF;
	arc=none smtp.remote-ip=91.218.175.125
Received: from mta0.migadu.com (out-125.mta0.migadu.com [91.218.175.125])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C24A8606A332
	for <linux-scsi@vger.kernel.org>; Sat, 19 Dec 2026 09:07:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C24A8606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=l82hBdPF
X-Envelope-To: linux-scsi@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=AeJvpZFYz7q1nUToONEnkVg6DT5Jf6kioGBtqJ9+PP0=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797671219; v=1; x=1798276019;
 b=l82hBdPF4o7cN9jOLUFAmlFmJX/kMjWzIQ6hO8LFhLt1KVd7m6NzQUAIqfGrw85239nJh2Xx
 TZSeRfXg23hdVPCmjKnrqO8uoZwXVzUhpPP3Kt/OtXty3LBqbUZ4DU0/ZBDAX9duOj9RouITume
 4eYXMfPcRaHeiONIKjcJ1Hs0=
X-Envelope-To: linux-scsi@vger.kernel.org
Received: by mta12.migadu.com with ESMTPS id 0bf5c7af86e8533c;
	Sat, 19 Dec 2026 09:06:59 +0000
X-Mizu-Trace-ID: 0bf5c7af86e8533c
X-Migadu-Flow: FLOW_OUT
Message-ID: <1310aa26-144a-490c-be40-c06f75c82d5a@linux.dev>
Date: Sat, 19 Dec 2026 09:06:59 +0000
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] ata: libata: move ATA_FLAG_SAS_HOST out of
 driver-reserved bits
To: Frank Vladmir MacBride III <frankvmacbride@gmail.com>,
 Damien Le Moal <dlemoal@kernel.org>, Niklas Cassel <cassel@kernel.org>
Cc: linux-ide@vger.kernel.org, linux-scsi@vger.kernel.org,
 linux-kernel@vger.kernel.org, Jason Yan <yanaijie@huawei.com>,
 Mikael Pettersson <mikpelinux@gmail.com>, Tejun Heo <tj@kernel.org>,
 stable@vger.kernel.org
References: <20261219034111.2047470-1-frankvmacbride@gmail.com>
Content-Language: en-US
From: John Garry <john.garry@linux.dev>
In-Reply-To: <20261219034111.2047470-1-frankvmacbride@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/19/26 03:41, Frank Vladmir MacBride III wrote:
> Bits 24 to 31 of ap->flags are reserved for flags that are private to
> the low-level drivers, but ATA_FLAG_SAS_HOST, which marks the ports
> that libsas creates, is defined as bit 24. Three drivers use that bit
> for a flag of their own:
> 
>    sata_sil24    SIL24_FLAG_PCIX_IRQ_WOC  SiI3124 in PCI-X mode
>    sata_promise  PDC_FLAG_GEN_II          second generation controllers
>    sata_svw      K2_FLAG_SATA_8_PORTS     8-port controllers
> 
> libata therefore treats the ports of these controllers as SAS ports:
> 
>   - ata_scsi_port_error_handler() does not queue ap->hotplug_task, so a
>     device that is attached after the port has been probed gets no SCSI
>     device, and a device that is detached is not removed.
> 
>   - ata_tport_add() registers the port with ata_port_sas_type, which has
>     no power management operations.
> 
>   - ata_scsi_qc_new() takes the qc tag from the budget token of the SCSI
>     command instead of the tag of its request.
> 
> The last point breaks sata_sil24 with a port multiplier. A budget token
> is unique per SCSI device only, while the tag selects the qc in
> ap->qcmd[] and the command slot of the controller, and both of these
> belong to the port. When two devices behind the multiplier have
> commands outstanding, the second command can be given the tag of the
> first. ata_qc_reinit() then wipes a qc that is in flight, and
> sil24_qc_prep() rewrites the PRB and the SGEs of a command slot that
> the controller is still executing. sata_promise and sata_svw have a
> queue depth of 1, so both values are always 0 there and only the first
> two points apply to them.
> 
> On a Mac Pro 5,1 with two SiI3124 controllers in PCI-X mode and SiI3726
> port multipliers with five disks each, the disks cannot be used. With
> v7.4-rc7, reading from the five disks of one multiplier at the same
> time gives (excerpt):
> 
>    ata11.03: exception Emask 0x2 SAct 0x100d602 SErr 0x0 action 0x6 frozen
>    ata11.03: irq_stat 0x00060002, ran out of SGEs while reading
>    ata11.03: failed command: READ FPDMA QUEUED
>    ata11: controller in dubious state, performing PORT_RST
>    WARNING: drivers/ata/libata-eh.c:4113 at ata_eh_finish+0xf8/0x110, CPU#10: scsi_eh_11/1895
>    sd 11:2:0:0: [sdh] tag#13 FAILED Result: hostbyte=DID_TIME_OUT driverbyte=DRIVER_OK cmd_age=34s
>    I/O error, dev sdh, sector 2511544704 op 0x0:(READ) flags 0x800 phys_seg 64 prio class 2
>    WARNING: drivers/ata/libata-core.c:5299 at ata_qc_issue+0x34c/0x3a0, CPU#10: kworker/10:1H/684
>    DMAR: [DMA Write NO_PASID] Request device [0000:08:00.0] fault addr 0xffb40000 [fault reason 0x05] PTE Write access is not set
> 
> A trace of ata_qc_issue and ata_qc_complete_* shows the first command
> that is issued with a tag which another device of the port still holds
> 88 ms after the reads start, and 57 such commands before the port stops
> making progress. Most reads fail or never return, and three completed
> without an error with wrong data. A disk that is powered on after the
> driver has been loaded is identified by libata, but no SCSI device is
> created for it. With a distribution kernel (Ubuntu 6.8.0-155) the same
> failure starts during boot, as soon as the disks have been attached.
> 
> With this patch on the same machine and kernel, two runs issued 166,280
> commands to the SiI3124 ports, with five disks on one port and, in the
> second run, ten disks on two ports. All 31 tags were in use and no tag
> was held by two devices at once. No read failed or returned other data
> than in a reference run, there was no warning and no DMAR fault, and
> powering an enclosure on and off added and removed its five disks.
> 
> ATA_FLAG_SAS_HOST was added as bit 25 by commit 5067c0469c64 ("ata: Add
> a new flag to destinguish sas controller"), where it already shared a
> bit with PDC_FLAG_SATA_PATA and K2_FLAG_NO_ATAPI_DMA, and it became
> bit 24 in merge commit a1480a166dd5 ("Merge branch 'for-4.1' of
> git://git.kernel.org/pub/scm/linux/kernel/git/tj/libata"). At that time
> it only selected the tag allocator, and both allocators handed out tags
> that were unique per port. The hotplug check was added by commit
> 6f54120e17e3 ("ata: do not schedule hot plug if it is a sas host"), the
> port type by commit 75e2bd5f1ede ("ata: libata-core: Do not register PM
> operations for SAS ports") and the budget token by commit 4f1a22ee7b57
> ("libata: Improve ATA queued command allocation"), which is where the
> tag collisions start.
> 
> Move ATA_FLAG_SAS_HOST to bit 3, which has been unused since commit
> 3696df309971 ("libata: remove ATA_FLAG_MMIO"), and leave the driver
> flags where they are. libsas sets the flag and libata tests it by name
> only, so nothing changes for SAS ports.
> 
> The collision was found with an LLM-based coding assistant while the
> failure above was being debugged. How it was used is described below
> the cut line.
> 
> Fixes: 5067c0469c64 ("ata: Add a new flag to destinguish sas controller")
> Fixes: 4f1a22ee7b57 ("libata: Improve ATA queued command allocation")
> Cc: stable@vger.kernel.org
> Signed-off-by: Frank Vladmir MacBride III <frankvmacbride@gmail.com>
> ---
> 
> Notes:
>      Testing
>      
>      v7.4-rc7 on the Mac Pro described above. Three kernels were built from
>      the same tree, the same .config (Ubuntu's 6.8.0-155 configuration
>      carried forward) and the same compiler, and were started with the same
>      command line, with the IOMMU at its default (on, translated, lazy
>      flush):
>      
>        A  v7.4-rc7 unmodified
>        B  v7.4-rc7 with only SIL24_FLAG_PCIX_IRQ_WOC moved to bit 25
>        C  v7.4-rc7 with this patch and the unmodified driver
>      
>      One run: start the kernel, stop udev, load sata_sil24 with tracing on,
>      set the disks read-only. Read eight 128 MiB regions of each of the five
>      disks behind one SiI3726 with direct I/O, one disk at a time, then all
>      five disks at once (40 readers on one port), twice. Power on a second
>      enclosure on the other controller, read all ten disks at once, power it
>      off again. The SHA-256 of every region is compared between the phases
>      and with a reference run on the distribution kernel (Ubuntu 6.8.0-155
>      with the change of B as an out-of-tree module). The ata_qc_issue and
>      ata_qc_complete_* events are checked for a tag that is issued to one
>      device of a port while another device of that port still holds it.
>      
>                             A         B         C run 1   C run 2
>        disks read           5         10        5         10
>        commands, SiI ports  25,441    103,633   62,668    103,612
>        tag held twice       57        0         0         0
>        reads                120       200       120       200
>        failed with EIO      59        0         0         0
>        never returned       15        0         0         0
>        wrong data, no error 3         0         0         0
>        WARNING              5         0         0         0
>        DMAR faults logged   34        0         0         0
>        disks added on       (2)       5 of 5    (1)       5 of 5
>          power-on
>        disks removed on     -         5 of 5    -         5 of 5
>          power-off
>      
>        (1) The enclosure was switched on after the script had stopped
>            waiting for it. The five disks were added; the ten-disk read and
>            the power-off check did not happen in that run.
>        (2) The enclosure was switched on 21 minutes after the script had
>            ended, in the same boot. libata identified the five devices
>            ("configured for UDMA/100"), but no SCSI device was created;
>            there was still none about 100 seconds later, when the state
>            was recorded.
>      
>      In A the phase with one disk at a time was clean. The collisions began
>      88 ms into the first phase with five disks. After the errors the reads
>      on four of the five disks stalled with no command outstanding
>      (device_blocked 1, device_busy 0, host_busy 0) until the script's time
>      limit, and the machine had to be power-cycled. B and C run 2 used all 31
>      tags of both ports, C run 1 those of the port it read.
>      
>      In B and C the only error messages from libata were two "failed to
>      IDENTIFY" for the first disk of the second enclosure while it was
>      spinning up (the third attempt succeeded) and, after that enclosure had
>      been powered off, those of its port multiplier going away ("failed to
>      read SCR 1", "qc timeout after 3000 msecs (cmd 0xe4)", "PMP
>      revalidation failed", "failed to recover PMP after 5 tries, giving
>      up").
>      
>      The DMAR faults (34 logged, tens of thousands rate-limited) all came
>      from the controller whose port had the collisions, and none came before
>      the first collision. B, C and the distribution kernel had none with the
>      same IOMMU settings, so I take them to be a consequence of the reused
>      command slots and not a separate problem.
>      
>      The failure was first seen on Ubuntu 6.8.0-155 (four failing runs),
>      and the machine has been running that kernel with the change of B as an
>      out-of-tree module since 2026-12-16, with 15 disks behind three port
>      multipliers. I can send the logs and the trace analysis of all runs.
>      
>      Not tested: sata_promise and sata_svw (no hardware; their case is from
>      reading the code), suspend/resume, and writes (the tests were read-only
>      on purpose). A libsas HBA with a SATA device was not tested either: the
>      machine has a pm80xx HBA, but nothing is attached to it. For that path
>      I only checked the generated code: sas_ata_init() sets the new bit and
>      ata_scsi_port_error_handler() tests the same one.
>      
>      Build checks, on libata for-next (83264369f1ff) with gcc 15.2: x86_64
>      allmodconfig, x86_64 defconfig with the drivers built in, i386
>      allmodconfig and x86_64 without CONFIG_PM and CONFIG_SATA_PMP, W=1, no
>      warnings; sparse output unchanged. With x86_64 allmodconfig, the only
>      objects under drivers/ata and drivers/scsi whose code changes are
>      libata-eh.o, libata-scsi.o, libata-transport.o and sas_ata.o, by the one
>      instruction that tests or sets the bit; all low-level drivers are
>      byte-identical.
>      
>      Stable: the hunk applies with offsets to 7.3.y, 6.18.y, 6.12.y, 6.6.y
>      and 6.1.y, and bit 3 is unused in all of them. Tag collisions need
>      4f1a22ee7b57 (v5.19); the hotplug part goes back to v4.16.
>      
>      Earlier discussion: the reservation was raised on linux-ide in April
>      2015, when ATA_FLAG_LOWTAG sat on bit 24, and ATA_FLAG_SAS_HOST was
>      named there as well:
>        https://lore.kernel.org/linux-ide/5528007D.1080703@cogentembedded.com/
>        https://lore.kernel.org/linux-ide/20150413152917.GE2596@htj.duckdns.org/
>      The pull request for 4.1 proposed to resolve the libata.h conflict with
>      ATA_FLAG_SAS_HOST = (1 << 25); the merge has (1 << 24):
>        https://lore.kernel.org/linux-ide/20150413153902.GF2596@htj.duckdns.org/
>      I found no report of this failure and no patch for it on the list.
>      
>      A build-time check that no ATA_FLAG_* reaches bit 24 would keep this
>      from coming back. I left it out to keep the fix small; I can send it as
>      a separate patch if you want it.
>      
>      Use of an AI coding assistant (Documentation/process/generated-content.rst)
>      
>      - Tool: Claude Code (Anthropic), model claude-fable-5-2, in two sessions
>        on 2026-12-16 and 2026-12-17. Earlier troubleshooting of the machine
>        with ChatGPT and OpenAI Codex did not find the cause and no part of
>        the patch comes from it.
>      - What it did: it found the bit collision while reading the kernel logs
>        of the failing machine against the libata and sata_sil24 source,
>        traced how the tag is chosen, searched the tree and the stable
>        branches for other users of the bits, wrote the one-line change and
>        the first draft of this changelog, ran the builds, the object
>        comparison, sparse and checkpatch, and wrote and ran the test scripts
>        on my machine under my supervision.
>      - Prompts, in summary: first "find out why the disks behind these port
>        multipliers fail on this Mac Pro"; then "prepare an upstream fix that
>        moves ATA_FLAG_SAS_HOST rather than the driver flag, check the
>        diagnosis independently, audit the flag users, and compare an
>        unmodified kernel, the driver-side workaround and this patch on the
>        hardware".
>      
>      I initially approached this as a hardware problem, working with ChatGPT
>      to troubleshoot the individual components, swapping drives, testing
>      enclosures and isolating variables until I could consistently reproduce
>      the issue.
>      
>      I then handed the investigation off to Claude Code, which identified the
>      conflicting bit definitions in the SATA driver and libata SAS-host
>      flags. Claude prepared the proposed fix, and together we validated it
>      against the original configuration on my physical hardware. I performed
>      the necessary physical interventions and supervised the testing.
>      
>      This was a collaborative effort in which I directed the investigation
>      and provided the hardware environment, while Claude Code performed the
>      root-cause analysis, patch preparation and automated testing. I have
>      reviewed the change and the code paths it affects myself, and I take
>      responsibility for it.

This commit message is comically long.

For the actual change below (and not the thesis above):

Reviewed-by: John Garry <john.garry@linux.dev>

> 
>   include/linux/libata.h | 2 +-
>   1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/include/linux/libata.h b/include/linux/libata.h
> index f2fd0899c195..14ded0369f12 100644
> --- a/include/linux/libata.h
> +++ b/include/linux/libata.h
> @@ -229,6 +229,7 @@ enum {
>   					    /* (doesn't imply presence) */
>   	ATA_FLAG_SATA		= (1 << 1),
>   	ATA_FLAG_NO_LPM		= (1 << 2), /* host not happy with LPM */
> +	ATA_FLAG_SAS_HOST	= (1 << 3), /* SAS host */
>   	ATA_FLAG_NO_LOG_PAGE	= (1 << 5), /* do not issue log page read */
>   	ATA_FLAG_NO_ATAPI	= (1 << 6), /* No ATAPI support */
>   	ATA_FLAG_PIO_DMA	= (1 << 7), /* PIO cmds via DMA */
> @@ -251,7 +252,6 @@ enum {
>   	ATA_FLAG_SW_ACTIVITY	= (1 << 22), /* driver supports sw activity
>   					      * led */
>   	ATA_FLAG_NO_DIPM	= (1 << 23), /* host not happy with DIPM */
> -	ATA_FLAG_SAS_HOST	= (1 << 24), /* SAS host */
>   
>   	/* bits 24:31 of ap->flags are reserved for LLD specific flags */
>   
> 
> base-commit: 83264369f1ff6e6ae52d2fe3e9dda6d34a003b5d

