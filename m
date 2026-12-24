Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798117916;
	b=GNbnSHMzamSDxOVj6+HZlQ3MCZYP6H/tx7/5z+3U9oaOlf31q0SIYsTQLq95pICx9t7M
	 LW24hzYoTCN9PVd3YX7rggF5/7lw3PGJV4OVAY99Y5sBzQLGsHPwISdGpQ9ozJLcI+k1e
	 U9g5USDV+Tjc2yrQoU0PIpyTO0rgkwGMe4l1e8VcSdOTMdxE74wzf1pvkGGh1wHYzIqYX
	 /Rbwli+XQ1Q/BihO4G6+5C74Ts5hE6CzU3jT2dnMvarxt7jA/C3cxgFYJTMlVm07DQO+C
	 CMlMvOeEwPh3St3QM6C08ohPQupWoxLKAKG2ZwqmE0amAwOV5whlcAXvkziIWU4dtiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798117916;
	h=Received:DKIM-Signature:Received:From:To:Subject:Date:
	 X-Bugzilla-Reason:X-Bugzilla-Type:X-Bugzilla-Watch-Reason:
	 X-Bugzilla-Product:X-Bugzilla-Component:X-Bugzilla-Version:
	 X-Bugzilla-Keywords:X-Bugzilla-Severity:X-Bugzilla-Who:
	 X-Bugzilla-Status:X-Bugzilla-Resolution:X-Bugzilla-Priority:
	 X-Bugzilla-Assigned-To:X-Bugzilla-Flags:X-Bugzilla-Changed-Fields:
	 Message-ID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:X-Bugzilla-URL:Auto-Submitted:MIME-Version;
	bh=Cb0CGJN1OWCO4p8qcagv5WReXEZ9I/bQ7CO/qT+gA6E=;
	b=D6zp69gLZOpShV4xbKiEtDWR331pYlU9fAO0Q/qyNUyOK5XIDdGclBIwnEDmBvwz7lxc
	 bUruXZ3SuzMutjGV8/a280dEYVuVGVt2RbanFnYPEvpcCVmD7KEId10vl7awQ1iIE0UxZ
	 9+bVFMKKL7uoWJoXiXvZj98XBtRzKRa3qCKUKy3I1p4xma/r5hdX2qEtCYokwW9Z4EKei
	 bN+Da//4+ewo42lNMka5OHvoG14bGD1HkAz3ZcXmnFXz/0fU2zny1tn+iOy50lHZxmzlE
	 v6MyOe6afgNARuEHV+OtJgQH2ayQUR01Uqpx301IkOaEuqGM7NuNNXU9qCn5bgV0RvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KOVGjphQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BBE3606A321
	for <linux-scsi@vger.kernel.org>; Thu, 24 Dec 2026 13:11:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KOVGjphQ
Received: by smtp.kernel.org (Postfix) with ESMTPS id 480791F000DA
	for <linux-scsi@vger.kernel.org>; Thu, 24 Dec 2026 13:11:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798117916;
	bh=Cb0CGJN1OWCO4p8qcagv5WReXEZ9I/bQ7CO/qT+gA6E=;
	h=From:To:Subject:Date:In-Reply-To:References;
	b=KOVGjphQmxrXJCp2FPZerAI8OT0gFqbMsoPtEjOC9IVqB/mpjadgPUIKuLvo5ZOZe
	 9PuFONXZSdVCG3nYBDpmdp6SYfivaFcPZNwpU870Dbu1n17P57ihWfSEGmaJgFYYdx
	 WLtpJDpVisYl+35x+ZZJgyQNRB+36d9CbxmN7W8S6kw83HWXzuq48hpn6+1SeAXxrc
	 Y72x0OykW6BL7GZZSnZVZfUQUoZYzrOgT7+nPRRJR1AF0fgB2LosjkZxoe4auBDVPj
	 0yUtoCMo6hVuy931I0B7Bs0W+eO2HQhkBzyiKGRuyDWPlVgvyJjRYZFKUqe3360QNb
	 n0NQ3kYg2248w==
Received: by aws-us-west-2-korg-bugzilla-alma10-1.codeaurora.org (Postfix, from userid 48)
	id 3F3CD240069F; Thu, 24 Dec 2026 13:11:56 +0000 (UTC)
From: bugzilla-daemon@kernel.org
To: linux-scsi@vger.kernel.org
Subject: [Bug 222477] Virtio SCSI disk names swap on warm reboot and cause a
 root-mount panic on Nutanix AHV
Date: Thu, 24 Dec 2026 13:11:56 +0000
X-Bugzilla-Reason: AssignedTo
X-Bugzilla-Type: changed
X-Bugzilla-Watch-Reason: None
X-Bugzilla-Product: IO/Storage
X-Bugzilla-Component: SCSI
X-Bugzilla-Version: 2.5
X-Bugzilla-Keywords: 
X-Bugzilla-Severity: high
X-Bugzilla-Who: bvanassche@acm.org
X-Bugzilla-Status: NEW
X-Bugzilla-Resolution: 
X-Bugzilla-Priority: P3
X-Bugzilla-Assigned-To: linux-scsi@vger.kernel.org
X-Bugzilla-Flags: 
X-Bugzilla-Changed-Fields: cc
Message-ID: <bug-222477-11613-4RIc6k4M6J@https.bugzilla.kernel.org/>
In-Reply-To: <bug-222477-11613@https.bugzilla.kernel.org/>
References: <bug-222477-11613@https.bugzilla.kernel.org/>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Bugzilla-URL: https://bugzilla.kernel.org/
Auto-Submitted: auto-generated
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

https://bugzilla.kernel.org/show_bug.cgi?id=3D222477

Bart Van Assche (bvanassche@acm.org) changed:

           What    |Removed                     |Added
----------------------------------------------------------------------------
                 CC|                            |bvanassche@acm.org

--- Comment #1 from Bart Van Assche (bvanassche@acm.org) ---
Kernel /dev/sdX device names are not guaranteed to be stable across boots.
The root cause here is not a regression in disk naming semantics, but a
timing shift between 7.2.10 and 7.3.6 exposing the pre-existing race in
asynchronous SCSI disk probing.

Why the disks swap
------------------
1. virtscsi_probe() calls scsi_scan_host(), and scsi_scan_channel() scans
   targets 0 and 1 in order. With CONFIG_SCSI_SCAN_ASYNC=3Dy (the default),
   scsi_finish_async_scan() -> scsi_sysfs_add_devices() calls
   scsi_sysfs_add_sdev() for 0:0:0:0 and 0:0:1:0 back-to-back.
2. sd_template.gendrv.probe_type is PROBE_PREFER_ASYNCHRONOUS
   (drivers/scsi/sd.c). In driver_allows_async_probing()
   (drivers/base/dd.c), PROBE_PREFER_ASYNCHRONOUS unconditionally returns
   true (so neither driver_async_probe=3D, sd_mod.async_probe=3D0, nor
   scsi_mod.scan=3Dsync makes sd_probe() synchronous).
3. device_add(&sdev->sdev_gendev) -> __device_attach() queues
   __device_attach_async_helper() onto async_wq, which is allocated with
   WQ_UNBOUND (kernel/async.c). Because unbound workers carry
   WORKER_NOT_RUNNING, pool->nr_running stays 0 and need_more_worker()
   remains true while pool->worklist is non-empty, so process_one_work()
   for 0:0:0:0 immediately kicks a second worker to run 0:0:1:0 in
   parallel on another CPU. In addition, if the submitting thread migrates
   across cache shards between the two enqueues (wq_affn_dfl defaults to
   WQ_AFFN_CACHE_SHARD), queue_work_node() can place the two work items
   into different unbound worker pools.
4. Although kernel/async.c assigns monotonic async_cookie_t values in
   submission order, __device_attach_async_helper() (and
   __driver_attach_async_helper()) ignores the cookie and does not call
   async_synchronize_cookie(). Since v5.3 (commit f049cf1a7b67, "scsi: sd:
   Rely on the driver core for asynchronous probing"), sd_probe() allocates
   sd_index_ida (ida_alloc(&sd_index_ida, GFP_KERNEL)) inside the async
   worker. Whichever worker reaches ida_alloc() first gets sda.

Changing probe_type to PROBE_FORCE_SYNCHRONOUS eliminates the race between
0:0:0:0 and 0:0:1:0 on a single host because sd_probe() runs inline during
scsi_sysfs_add_sdev(). However, we won't switch sd back to
synchronous probing or add a driver_sync_probe=3D knob for the reasons
already discussed in the LKML thread you linked. The supported fix is a
persistent identifier such as root=3DPARTUUID=3D... or root=3DPARTLABEL=3D.=
..
(handled natively in block/early-lookup.c without an initramfs, as you
verified), or UUID=3D/LABEL=3D/by-* when booting with an initramfs.

--=20
You are receiving this mail because:
You are the assignee for the bug.=
