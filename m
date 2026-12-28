Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798469261;
	b=OKP4OvYCMe+fxVUfzmFpyDMZEAZnVsoLPIwM1LV2T0KpKWbcfykigG9b3wgHxdRMrv8Q
	 ZSD/vrI7vfNhEDDBKSPpTxVt6RdkqO7Lm5cJnicTdl10nOG8eVqjrS7c11gBbyftmgA5U
	 DPxDWYJMF3GBYJdnFMNN5JyDa4x1fGicFHwCTuTcXeBhKFPZ22n3LPfGkcdborfNHdG9z
	 DwnvjCEDgEx0p3FiTdq6TUTSPxvsnQ72DUM0Q68wSALpQ2h+quLmgQPqamG3y1b1VdRHr
	 RfBIZLM0/HZMoFDncVeHfO+bE09GAIYtEP/9jkrSY98hMzMyDDZgnavodtXdT65uIWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798469261;
	h=Received:DKIM-Signature:Received:From:To:Subject:Date:
	 X-Bugzilla-Reason:X-Bugzilla-Type:X-Bugzilla-Watch-Reason:
	 X-Bugzilla-Product:X-Bugzilla-Component:X-Bugzilla-Version:
	 X-Bugzilla-Keywords:X-Bugzilla-Severity:X-Bugzilla-Who:
	 X-Bugzilla-Status:X-Bugzilla-Resolution:X-Bugzilla-Priority:
	 X-Bugzilla-Assigned-To:X-Bugzilla-Flags:X-Bugzilla-Changed-Fields:
	 Message-ID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:X-Bugzilla-URL:Auto-Submitted:MIME-Version;
	bh=wXWT/qzI7qiU9VdR/aNFyM6ddYhIL35Qf4rJxPq4vXU=;
	b=gtdkGfFrLMIEvTiE6meoeH1hV2omeWPi9pjDIyYmjKEY/wklqS3JW9ocyVtTANWAqWe9
	 gz45bnMBpSGRVOdbHtJBndsTaqTjdr54KHWQLc2dhkYndVR04v/kDdO01SvBbbhvicEND
	 neRQGaJnND1/19rwHaOaNoO+gDtOfe4416EAhZM2B5BdmSnS6IaI3tOzAjmuMtoEGAlfW
	 50NoWXPPqQKBeB2dBGkDsgvoMEoseMykASGgTB3GuW94G1Hc4RyFI6RNl13aThfmVe9Zb
	 EeIunvDUQDRz2W52nHJm8Iu7E1983EMxbeIbjRY/5Z93sJrUn0GT6+Mc9sDXirJ2Y6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HczCypf7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 942F5606A31F
	for <linux-scsi@vger.kernel.org>; Mon, 28 Dec 2026 14:47:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HczCypf7
Received: by smtp.kernel.org (Postfix) with ESMTPS id 5A8431F000DE
	for <linux-scsi@vger.kernel.org>; Mon, 28 Dec 2026 14:47:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798469261;
	bh=wXWT/qzI7qiU9VdR/aNFyM6ddYhIL35Qf4rJxPq4vXU=;
	h=From:To:Subject:Date:In-Reply-To:References;
	b=HczCypf7pmgGRJ++S4m9feiI9kSYuGALlcC67JV08dSQLakjRAqkSCqWSAvouwB7l
	 JUy3vcQWNmBDQ+2Rcy2mfyx1bcX+/ftZto37NKUN/ptdTNRS0XAUlUTOMEk46s6MN/
	 j9Qs4TbMrSConReAYTsJGW9G0Fo77IsO6vgZcg7r49j+/u6/LGtAxTLDwF4hEsXVxB
	 dtQRGmRfuBH05Mh3EynISe6dw26xwFkGnnnAzyetFSDaQWrXZVFoL/rUgULKdG73H/
	 Oy+CrXvdEh28lgv+ilEfJa9ShpXnS+aNm+baVTmWfAIv1RLoDUmJNrddVGcL2/gM5W
	 sS1QXKpR8PnVg==
Received: by aws-us-west-2-korg-bugzilla-alma10-1.codeaurora.org (Postfix, from userid 48)
	id 55DB1240069F; Mon, 28 Dec 2026 14:47:41 +0000 (UTC)
From: bugzilla-daemon@kernel.org
To: linux-scsi@vger.kernel.org
Subject: [Bug 222477] Virtio SCSI disk names swap on warm reboot and cause a
 root-mount panic on Nutanix AHV
Date: Mon, 28 Dec 2026 14:47:41 +0000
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
X-Bugzilla-Changed-Fields: 
Message-ID: <bug-222477-11613-Ld58giMWtZ@https.bugzilla.kernel.org/>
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

--- Comment #3 from Bart Van Assche (bvanassche@acm.org) ---
Yes, the conclusion still applies, but the path differs from the one I
described. I was also wrong to call CONFIG_SCSI_SCAN_ASYNC=3Dy the default:
that option has no default and hence is off unless selected.

CONFIG_SCSI_SCAN_ASYNC / scsi_mod.scan only control how the host is
scanned, not how sd binds to the devices that were found. With synchronous
scanning and with virtio_scsi and sd built in, the following happens:

1. virtio_scsi is initialized before sd (link order in
   drivers/scsi/Makefile). It scans the host synchronously, so 0:0:0:0 and
   0:0:1:0 are registered, in that order, before sd is.
2. init_sd() registers the sd driver. driver_attach() iterates over the
   SCSI devices in registration order. Since sd uses
   PROBE_PREFER_ASYNCHRONOUS, __driver_attach() does not call sd_probe()
   but calls async_schedule_dev(__driver_attach_async_helper, dev) for
   each device.
3. The work items run concurrently on an unbound workqueue. The first
   worker to reach ida_alloc(&sd_index_ida) in sd_probe() gets sda.

So submission is ordered but execution is not, which matches your
instrumented boot. My previous comment described __device_attach(), the
path used when sd is already registered while devices are being added. The
race is the same in both cases.

Async work items on an unbound workqueue have never been guaranteed to run
in submission order. Please use root=3DPARTUUID=3D... or another persistent
identifier, also for /etc/fstab and any other configuration that refers to
/dev/sdX.

--=20
You are receiving this mail because:
You are the assignee for the bug.=
