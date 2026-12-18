Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=199.89.1.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797607105;
	b=wx/v99lL0LzPFg+dWlHtO/ESvhPSvOTFj+NR4tUh+GCayKdNAfG8EvIflxJyAzjXPsEm
	 og17+IpEP6SsUjR98Xev6sorRNM1w8z+b9JwfRldU6RbMro9+sapHRHNww2UQUBbcb9G4
	 Q4uWmDgFZObMdCZaEsG3/ws/9pt46XVcSmSG3j8MMnrpqXh0IyOA1chFnLei/fH6nQhZu
	 e5vQp7TYCEnOfrKsDSKUAMDfWoc+TVxF+a0c43C99DHkA/SIThuEPEbcdh65uBJ7HKwCw
	 Dl/whhqeQqtF0+rtKyL9FtTEKvxmWPE/c/ALqPADRPhFqfKvs/mRypnvMeFCraqP4Yg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797607105;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=nHGLIur/ZH+Tw6NlMVvlTMYzRH4/KdEDOLIjn/5sqD0=;
	b=3Msv/loCtBRa9440tFLj3p/8n0ovtCsNjnzciaguE7PSQPeACGSCQeuA9dI2pVRvbBZI
	 6XStGisvHaiYcCg2N9WiyUsorAu3Agmsz8YrNB7i+h2l3L3Tv7yE9zJsrML2vhbUjx5QA
	 H+L0Ma9d/LuKK3yMFP28/gqt+3YCPWYI/vgSEceOIwZTSrHyaOnKV8NNN1Et7ENbXfn1L
	 /Y00WR6RtXkamP4Wkn7eZEmUZcH7RFHP/E6WJi5XOJO9uhKaVe+oHRLMfLYmyzsVuYTzN
	 JeVgcKTD7OhpBG6Th82TVJzNoDHRe6z1m58WV/+Mow5LpTMP6RWkGUqis/4iHcctOlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=acm.org;
	spf=pass smtp.mailfrom=acm.org;
	dkim=pass header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=LhAQbqAG;
	arc=none smtp.remote-ip=199.89.1.16
Received: from 013.lax.mailroute.net (013.lax.mailroute.net [199.89.1.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69585606A68F;
	Fri, 18 Dec 2026 15:18:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69585606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=acm.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=acm.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=LhAQbqAG
Received: from localhost (localhost [127.0.0.1])
	by 013.lax.mailroute.net (Postfix) with ESMTP id 4jrWWM5yGlzlfhPn;
	Fri, 18 Dec 2026 15:18:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=acm.org; h=
	content-transfer-encoding:content-type:content-type:in-reply-to
	:from:from:content-language:references:subject:subject
	:user-agent:mime-version:date:date:message-id:received:received;
	 s=mr01; t=1797607082; x=1800199083; bh=nHGLIur/ZH+Tw6NlMVvlTMYz
	RH4/KdEDOLIjn/5sqD0=; b=LhAQbqAG/nfIKxCgwbUX7AUDd8ang4sMJCNAmsm2
	Z/Oia3Xi1gD4vknxrAv7jJUOceJUQskrVGGWxsPkNODV9NtnB8FnHdEeJVSoZk66
	A2bP7qCMduEw9R7y7jgv95MVwPTVO4RDq8yEMbjJG718XrlVP6QImhg0NXYg1q9r
	eBCnjuvwxb8ljFH57NuW2bQ4loMS8j0v0lbiZBokFOqom3fX5HMYQTSuQB2+m+ZW
	GIIB0SnhDsinOjVpPC32S05GTWYw9KC7XGTQjhqpSNpkGNKAlKwbUdVnX3cwjmb/
	xwCkJIqO+iCMV8n0EkeD3D6SkWoZVhRd7ABBB83ERUUo9Q==
X-Virus-Scanned: by MailRoute
Received: from 013.lax.mailroute.net ([127.0.0.1])
 by localhost (013.lax [127.0.0.1]) (mroute_mailscanner, port 10029) with LMTP
 id B7Fb9Q_AOx7o; Fri, 18 Dec 2026 15:18:02 +0000 (UTC)
Received: from [192.168.51.14] (c-24-6-239-25.hsd1.ca.comcast.net [24.6.239.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bvanassche@acm.org)
	by 013.lax.mailroute.net (Postfix) with ESMTPSA id 4jrWVx2NcLzlfpMf;
	Fri, 18 Dec 2026 15:18:01 +0000 (UTC)
Message-ID: <e8211af2-e9b7-4ea0-8349-b32683dffbb4@acm.org>
Date: Fri, 18 Dec 2026 07:17:58 -0800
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
Subject: Re: [LSF/MM/BPF TOPIC] UFS driver architecture: defining block and
 SCSI boundaries
To: Jaemyung Lee <ldc.jml@gmail.com>, lsf-pc@lists.linux-foundation.org
Cc: Jaemyung Lee <jaemyung.lee@samsung.com>, linux-scsi@vger.kernel.org,
 linux-block@vger.kernel.org,
 "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
 "Martin K. Petersen" <mkp@kernel.org>, Jens Axboe <axboe@kernel.dk>,
 Alim Akhtar <alim.akhtar@samsung.com>, Avri Altman <avri.altman@wdc.com>,
 Bean Huo <beanhuo@iokpp.de>, Greg Kroah-Hartman
 <gregkh@linuxfoundation.org>, Hannes Reinecke <hare@suse.de>,
 Jiang Jianjun <jiangjianjun3@huawei.com>,
 Andreas Hindborg <a.hindborg@kernel.org>
References: <20261218085617.1492482-1-jaemyung.lee@samsung.com>
Content-Language: en-US
From: Bart Van Assche <bvanassche@acm.org>
In-Reply-To: <20261218085617.1492482-1-jaemyung.lee@samsung.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable

Hi Jaemyung and Andreas,

Below is a summary of the problems with attaching a standalone UFS
driver directly to blk-mq and bypassing the SCSI mid-layer, ordered
from biggest concern to smallest concern.

1. Userspace ABI breakage and incompatibility with replacing ufshcd

Linux requires stable userspace ABIs, and UFS has a large deployed
userspace ecosystem (Android, ChromeOS, automotive, embedded):

- Block device paths: moving away from /dev/sd* (and /dev/block/sda*,
   by-name symlinks, Android fstab/vold, and udev SCSI rules) to
   /dev/ufs* breaks existing userspace and boot configurations.
- /dev/sg* and SG_IO: production tooling relies on SG_IO for Field
   Firmware Update (WRITE BUFFER), RPMB provisioning (SECURITY PROTOCOL
   IN/OUT), sg3_utils, ufs-utils, sanitize/purge, and OEM diagnostics.
- /dev/bsg/ufs-bsg<host_no>: ufs-utils and vendor tools rely on ufs-bsg
   for raw Query UPIUs, UIC DME commands, and UFS 4.0 Advanced RPMB.
- Sysfs, hwmon, debugfs, and tracepoints:
   Documentation/ABI/testing/sysfs-driver-ufs documents 311 ABI paths,
   including /sys/bus/platform/drivers/ufshcd/* (RUFS registers as
   "rufs"), 15 per-LU attributes under
   /sys/class/scsi_device/*/device/unit_descriptor/* and dyn_cap_needed,
   plus standard SCSI sysfs attributes (queue_depth, state, timeout,
   vendor, model, ioerr_cnt, iotmo_cnt), ufs-hwmon, debugfs, and
   ufs_trace.

Userspace should not need to know which UFS driver is active in the
kernel. Arguing that a new driver implies a new ABI directly
contradicts the goal of replacing ufshcd, while keeping both drivers
side-by-side causes PCI/DT device-ID binding conflicts (RUFS already
binds the same PCI IDs as ufshcd-pci and Qualcomm compatibles as
ufs-qcom) and doubles maintenance effort.

2. Duplicating the SCSI mid-layer while UFS remains a SCSI transport

JEDEC UFS mandates SAM, SPC, SBC, and ZBC as its application layer. As
long as the UFS specification requires SCSI, every UFS device and
firmware still executes SCSI CDBs and returns SAM status and sense
data. Bypassing the Linux SCSI mid-layer therefore does not remove SCSI
or simplify the end-to-end UFS ecosystem; it forces a second, parallel
re-implementation of scsi_lib, scsi_error, scsi_scan, sd, sd_zbc, sg,
and SCSI ioctls=E2=80=94repeating the failed drivers/block/ub.c experimen=
t from
USB Mass Storage. A non-SCSI driver would only make sense after JEDEC
standardizes a native (non-SCSI) UPIU command set.

The RUFS prototype already contradicts the earlier claim that the SCSI
layer stays small: adding only partial SDB/MCQ error handling grew
drivers/rufs/ from 10,005 lines to 14,406 lines (queue.rs alone grew
from 1,516 to 3,296 lines), with SCSI logic scattered across
protocol/scsi.rs, protocol/upiu.rs, and queue.rs, while still missing
most of sd and ufshcd (for comparison, all of drivers/ufs/core/*.c is
~18,000 lines).

3. Weak and misdiagnosed motivation

With the original RFC rationale (JEDEC features blocked by SCSI)
retracted, the remaining motivation does not justify a separate
subsystem:

- SCSI has already evolved to support UFS features (e.g., SCSI simple
   copy and write group numbers), REQ_OP_DRV_IN/REQ_OP_DRV_OUT already
   support driver-specific commands, and the one concrete JEDEC/T10
   conflict identified (zoned UFS READ(10)/WRITE(10) vs. TYPE_ZBC
   16-byte commands) only needs a focused in-tree fix.
- The three cited commits do not demonstrate an architectural dead-end
   in SCSI: 88b099006d83 reverted a buggy driver patch (a113eaaf8637)
   that wired ufshcd_err_handler into eh_strategy_handler without
   draining shost->eh_cmd_q while still taking host_sem and calling
   pm_runtime_get_sync() inside EH (whereas libata and libsas implement
   eh_strategy_handler cleanly). 7029e2151a7c and 01d5e237b339 were
   localized ~25-35 line fixes in ufshcd.
- Replacing an entire production subsystem instead of fixing ufshcd's
   locking, writing a proper eh_strategy_handler, or adopting per-device
   SCSI EH fails basic cost/benefit analysis.

4. Unproven power-management hypothesis and same PM/EH deadlock risk

PM/EH interaction is half of the stated motivation, yet PM remains
completely unimplemented (and is not expected even by March 2027).

Real UFS PM spans per-LU runtime idleness, Device W-LU (0xD0) START
STOP UNIT transitions (coordinated with BKOPS and WriteBooster flush in
Hibern8), UniPro Hibern8/Auto-Hibern8, devfreq clock scaling,
regulators, PHY, and system suspend/resume/shutdown. Because each LU is
an independent gendisk/request_queue and START STOP UNIT is issued
in-band over the shared transfer ring while EH requires clocks and the
link to be active, the 4-way synchronization between the Linux PM core,
host serialization locks, blk-mq quiescing/tag allocation, and in-band
PM commands still exists without SCSI. RUFS's combination of
control_lock, blk_mq_quiesce_tagset(), and a shared TagSet with no
reserved tags is structurally poised to reproduce the exact same PM/EH
deadlocks once PM is added.

5. Regressions and structural flaws in the proposed UFS EH model

Inspecting the rufs-7.3/public prototype reveals concrete regressions
compared to ufshcd + SCSI today:

- Worse host-wide blocking on single-command timeouts: despite
   criticizing eh_strategy_handler for host-wide blocking, RUFS
   immediately calls blk_mq_quiesce_tagset() and claims every in-flight
   request across all LUs on every single timeout before attempting
   QUERY TASK or ABORT TASK. Linux SCSI already handles single-command
   timeouts via asynchronous abort (scsi_abort_command() ->
   ufshcd_abort()) without entering SHOST_RECOVERY or stalling other
   LUs.
- Tag-starvation deadlock (no reserved tags): UfsDev::request_queue
   shares the same TagSet as all LUs with nr_reserved_cmds =3D 0. When al=
l
   tags are busy or stuck on LU I/O, any UfsDev::submit() (Query, NOP,
   BKOPS/WB, exception events, sysfs, or future PM START STOP UNIT)
   blocks waiting for a tag=E2=80=94the exact deadlock that required
   UFSHCD_NUM_RESERVED and queue_reserved_command in ufshcd. Borrowing
   tag (transfer_slots - 1) only works after a full controller stop.
- Over-aggressive host fail-stop ("bricking") and permanent leaks:
   controller recovery has only a one-attempt budget (vs.
   MAX_ERR_HANDLER_RETRIES =3D 5 in ufshcd); there is no per-LU offline
   state (a failing LU kills all healthy LUs); DEVICE_FATAL_ERROR and
   SYSTEM_BUS_FATAL_ERROR immediately fail with EOPNOTSUPP and brick the
   host whenever the variant lacks a hardware GPIO reset (all PCI,
   Intel, Samsung, and QEMU variants); claim_recovery_requests() polls
   for only 10 ms (100 * 100 us) for transient ARef references and
   permanently marks the host Failed if preempted longer; and failed
   stop/cleanup paths call core::mem::forget() on the recovery/host
   graph or leave tags permanently pinned.
- Missing post-reset verification and volatile state restoration: after
   LU or controller reset, RUFS does not verify LU readiness with TEST
   UNIT READY (or START STOP UNIT on NOT_READY / INITIALIZING COMMAND
   REQUIRED). After HCE reset it restores no volatile state (inline
   encryption keyslots via blk_crypto_reprogram_all_keys(), WriteBooster,
   Auto-Hibern8, Exception Event enables, BKOPS, TX equalization, clock
   scaling, power-on write protect, or MCQ ESI routing).
   validate_recovery_params() also bricks the host if any unit
   descriptor field changes across reset.
- Missing UFS-specific error paths and WLUN rules:
   UicErrorStatus::requires_recovery() ignores LINERESET
   (PHY_ADAPTER_LAYER_GENERIC_ERROR, which can drop the link to PWM mode
   and require power-mode restoration), DL_NAC_RECEIVED, DL_TCx_REPLAY,
   and Auto-Hibern8 errors. Response-UPIU Exception Events (urgent
   BKOPS, thermal alerts, WriteBooster flush, dynamic capacity) are
   ignored. There is no enforcement of UFS Well-Known LUN rules (ABORT
   TASK and LOGICAL RESET to Device W-LU 0xD0 are illegal per spec).
   TaskManagement hardcodes slot 0 and marks itself permanently Unusable
   after one timeout until controller reset. Concurrent timeouts across
   two LUs skip LU reset and jump directly to controller reset.

6. Broken and incomplete SCSI/sd completion, sense, and retry semantics

Even after the prototype's EH work, its SCSI handling exhibits many of
the exact subtle bugs that scsi_check_sense(),
scsi_decide_disposition(), scsi_io_completion(), and sd_done() already
prevent:

- Only UNIT_ATTENTION is retried on CHECK CONDITION:
   * RECOVERED_ERROR (0x01) is wrongly completed as BLK_STS_IOERR
     instead of success.
   * Deferred sense (0x71/0x73) is treated as a current error instead of
     retried.
   * NOT_READY (0x02) + ASC 0x04 (becoming ready, SSU/sanitize/format in
     progress) fails immediately with EIO instead of delayed retry.
   * ABORTED_COMMAND (0x0B) is never retried (nor are CDL timeouts
     distinguished).
   * MEDIUM_ERROR (0x03) is neither mapped to BLK_STS_MEDIUM nor
     partially completed via the sense INFORMATION field
     (sd_completed_bytes()), nor retried for retryable ASCs.
   * DATA_PROTECT (0x07) does not distinguish thin-provisioning
     BLK_STS_NOSPC (0x27/0x07) or zoned BLK_STS_ZONE_OPEN_RESOURCE.
   * ILLEGAL_REQUEST (0x05) is not mapped to BLK_STS_TARGET and does not
     dynamically disable unsupported features (e.g., sd_disable_discard).
   * NO_SENSE (0x00) false check conditions and Unit Attention side
     effects/uevents (CAPACITY DATA HAS CHANGED, REPORTED LUNS DATA HAS
     CHANGED, MODE PARAMETERS CHANGED, INQUIRY DATA HAS CHANGED, thin
     provisioning soft threshold) are missing.
- Broken congestion/flow control: SAM_STAT_BUSY and
   SAM_STAT_TASK_SET_FULL requeue immediately with zero delay while
   consuming the 5-retry budget, with no queue-depth ramp-down/ramp-up
   (scsi_track_queue_full()), turning normal queue congestion into hard
   EIO. REQ_FAILFAST_* wrongly suppresses retries for BUSY/TASK_SET_FULL,
   and SAM_STAT_TASK_ABORTED is failed as BLK_STS_TARGET instead of
   retried.
- Overly strict UPIU response validation: reported_sense_len > 18
   triggers host recovery (InvalidSenseLength) instead of clamping, and
   a non-zero residual with zero underflow/overflow flags triggers host
   recovery (InvalidResidual), breaking real UFS devices that omit those
   flags (explicitly worked around in ufshcd.c). Partial completions,
   unaligned-residual rounding, and RQF_MIXED_MERGE handling are absent.

7. Extensive missing block, sd, and UFS features (including data safety)

- Data-integrity and correctness omissions: write cache (WCE) and FUA
   (DPOFUA) are neither read via MODE SENSE (10) nor advertised to the
   block layer (risking silent data loss on power failure when write
   cache is enabled); shutdown does not send START STOP UNIT; and write
   protection (MODE SENSE WP / bLUWriteProtect) is not enforced via
   set_disk_ro().
- Major missing features: inline encryption (blk_crypto /
   ufshcd-crypto, mandatory on Android), RPMB (ufs-rpmb via SECURITY
   PROTOCOL IN/OUT and Advanced RPMB), zoned UFS (TYPE_ZBC / sd_zbc),
   REPORT LUNS (missing sparse LUs and all Well-Known LUs: Device, RPMB,
   Boot, Report LUNs), VPD 0xB0/0xB2 discard limits (discards >=3D 4 GiB
   fail due to u32 data_len overflow in lu.rs), INQUIRY and VPD
   0x80/0x83 (serial/WWN for /dev/disk/by-id and multipath), READ
   CAPACITY (10/16), write hints / SCSI Group Number, WRITE_ZEROES,
   SECURE_ERASE, atomic writes, persistent reservations, and
   dma_pad_mask =3D PRDT_DATA_BYTE_COUNT_PAD - 1.

8. Vendor-driver migration, silicon quirks, and contributor ecosystem

- drivers/ufs/host/ contains 16 vendor host drivers (>13,200 lines across
   Qualcomm, MediaTek, Exynos, Intel/PCI, DesignWare, Cadence, AMD,
   HiSilicon, Renesas, Rockchip, Spreadtrum, and TI) relying on 33
   ufs_hba_variant_ops callbacks and dozens of real-world silicon and
   device quirks (e.g., UFSHCD_QUIRK_MCQ_BROKEN_RTC,
   UFSHCD_QUIRK_BROKEN_OCS_FATAL_ERROR,
   UFS_DEVICE_QUIRK_RECOVERY_FROM_DL_NAC_ERRORS,
   UFSHCD_QUIRK_PRDT_BYTE_GRAN). RUFS currently has only a minimal PCI
   frontend and a partial Qualcomm frontend without these quirks.
- Most existing UFS driver contributors and SoC/device vendor engineers
   are not familiar with Rust, which creates a significant adoption and
   long-term maintenance barrier.
- Building and hardening storage EH is a multi-year undertaking (cf.
   Hannes Reinecke's multi-year scsi_eh work), and RUFS additionally
   requires substantial out-of-tree Rust blk-mq/DMA/IRQ/platform
   abstractions (including custom TagSet::try_shared_tag_to_rq()
   refcounting) that expand core review surface solely to duplicate
   drivers/scsi/.

9. Standards-governance and filesystem-fragmentation risks

Decoupling UFS from SCSI to accommodate non-T10 JEDEC or vendor
commands weakens standards discipline (past JEDEC proposals have
included ZBC-like commands bolted onto non-ZBC block devices and
JEDEC-specific copy-offload commands instead of T10 standardization).
Filesystems depend on shared block-layer abstractions across NVMe and
SCSI; vendor- or model-dependent storage commands complicate the block
layer and every filesystem.

10. Lack of real-hardware EH validation and unproven performance

- All new EH paths have been tested only on QEMU (with local
   un-upstreamed QEMU modifications), leaving real silicon errata,
   broken MCQ RTC registers, UniPro link/PHY instability, and
   PM/clock/regulator races completely untested.
- No performance advantage has been demonstrated: the only real
   hardware measurements were on legacy SDB-only Intel UFSHCI 2.1
   (sensitive to CPU/IRQ affinity, 28-57% CV over 3 samples on randread,
   within 1.1% on randwrite/randrw), with no MCQ hardware data.
- Furthermore, RUFS currently runs all I/O completions in threaded IRQ
   context (because locks are not IRQ-safe) and shares a single PCI IRQ
   vector across all handlers including every MCQ CQ, hurting latency
   and scalability.

11. Smaller implementation and process gaps

- Multi-controller disk naming collision: lu.rs names LUs "ufs<lun>"
   with no host/controller index, colliding immediately on systems with
   more than one UFS controller.
- Under-accounting of SCSI infrastructure: earlier comparisons of what
   the SCSI mid-layer provides omitted core helpers such as SCSI DMA
   mapping support alongside LU scanning, timeouts, I/O pausing,
   /dev/sg*, /dev/bsg*, and zoned storage.
- Attribution process: the original RFC omitted the required
   Assisted-by: tag despite LLM assistance in review, testing, and patch
   preparation (acknowledged for future revisions).

Bart.
