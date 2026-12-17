Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797513862;
	b=yVKR9AfJBkMUDJGpsaEk3mEn6wpvsSEoUW490RoW2YBk/j+kT4dnbPOZ7nUD7A+GEQ3H
	 WybDduyzZv4rvA3nziYAR1j8EdI5Llo9Uq6cscyXce5Bcp4zG6tskZvcWHElijE4BIUgP
	 V9TlIihk2zyK7mUGy/8/kUWGaokOSIt3fDvZOk2HEFhEzSdtJRV70U3Dz62Ft7qidjXpU
	 6utpv3jBPYRErlD/G87ffib1ZfkXywL/bSVo3lmfeBM2BFtmF4l+B725N1ACe9YRmRXG9
	 Mw29GoZruz9CP3IWOYGD+LRfk3ZZD10DgxaYcDigRtTYuq3Bfq9ii6XDrDO1cmUjV2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797513862;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Nu2BjLSQhIiOGJPRI24oTmQfI/XC/uni0h2SkJjpkVI=;
	b=lFTYzYXCO6woB7x+z4LLi7/Ol7bGbrcTbH1F0Aoi26/ssXmquYWW/8H2LFpucKYheFXj
	 V81fnHBBt4jBmvbGEGp++ROP4a0ew4C0Mp/D0+1btNPP7GIGzXSG+V4qMUabI6USkxCz9
	 Nj4eYV8eB37PPqEBQlI/UkuguE5B3Vpvy+aRai068LquMp8S0ohiLK3lVQaoEWspdZN4m
	 XInHAD/YLDSwJ4Jijrk3plyGHG5d08EdRdcMJHX7hR1Pr7W5nq43gGb6cGsmuuXSGbhDs
	 TZf1PF3qCO1qaMoSHjHcCcMPtd3F+p60D3brjRz0UvXfEX9mBYudhPiCsaXtU1Z9DtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hASwpyVh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87CBF606A31D
	for <linux-scsi@vger.kernel.org>; Thu, 17 Dec 2026 13:24:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hASwpyVh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0C09A1F01565;
	Thu, 17 Dec 2026 13:24:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797513862;
	bh=Nu2BjLSQhIiOGJPRI24oTmQfI/XC/uni0h2SkJjpkVI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=hASwpyVhmrwy8ROT9NX9KYmJal60IskyLr1ypTNnun1B5lT4TYpRIf1njL6U5imVq
	 g+8oIwP0lrUSSnQQr/l/3ZBFJUsBBetPQwcT/v1SNEUnkznYokhcsiGVnVpZ45ZE4R
	 DighPpIMohKjqQka6C39PGQpdh7a/+9PWxry6eeHGQIMnLZOfN4TROgfcweJtFHkJd
	 m7DJT8UqkeYjBfGZX65nTF23o+5utkt/6OWXz/akgf8cFFSrPQ+ytxjlNal2BJoy8v
	 D2N5gXSl9v0p3pe9mJTBAEqo6nage2ev2UgjX1o0K8NYmDOsKRkuScTbcKCrSWbOfd
	 AcKyjRyk4LEow==
Message-ID: <sashiko-outbox-275350@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] scsi: qla2xxx: Do not dump ISP82xx/8044 firmware under
 hardware_lock
Reply-To: sashiko-reviews@lists.linux.dev
To: "Sasha Levin" <sashal@kernel.org>
Cc: linux-scsi@vger.kernel.org
In-Reply-To: <20261217130438.2742471-1-sashal@kernel.org>
References: <20261217130438.2742471-1-sashal@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 13:24:21 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] scsi: qla2xxx: unlocked ha->flags bitfield RMW race in
  qla2xxx_dump_fw()
- [Medium] scsi: qla2xxx: unserialized P3P qla2xxx_dump_fw() races SCSI
  host block
- [Low] scsi: qla2xxx: missing Fixes trailer for qla2xxx_dump_fw()
  regression
--

commit db4a75694a6d0ecbfcc286de8a7fcabf142dcf58
Author: Sasha Levin <sashal@kernel.org>

> scsi: qla2xxx: Do not dump ISP82xx/8044 firmware under hardware_lock
>
> On ISP82xx and ISP8044 adapters with allow_cna_fw_dump set, a mailbox
> command timeout or a firmware system error sleeps with hardware_lock
> held and interrupts disabled. qla82xx_fw_dump() and qla8044_fw_dump()
> take the IDC lock, which sleeps while the hardware semaphore is busy,
> and then wait for the chip reset in a loop of msleep(1000) that can run
> for up to MAX_LOOP_TIMEOUT seconds. The reset is done by the DPC
> thread, which skips its work while the mailbox command is still marked
> busy, or which is itself the caller. Meanwhile the adapter's interrupt
> handlers spin on hardware_lock. Only root can set allow_cna_fw_dump;
> after that, a mailbox command that times out or a system error reported
> by the firmware is enough.
>
> The mailbox timeout reaches the dump through qla2xxx_dump_fw(), which
> takes hardware_lock around ->fw_dump(). The system error AEN reaches it
> through qla2x00_async_event(), which the 82xx and 8044 interrupt
> handlers call in hard interrupt context with hardware_lock held.
>
> The 82xx/8044 dump does not touch ha->fw_dump or the ISP registers
> that hardware_lock serializes. It blocks SCSI requests, sets
> ha->flags.isp82xx_no_md_cap, sets the reset owner in the CRB device
> state under the IDC hardware semaphore (on 82xx this also sets
> ha->flags.nic_core_reset_owner) and waits for the reset. The 82xx CRB
> accessors take ha->hw_lock themselves, and the sysfs ISP reset runs a
> similar sequence without hardware_lock. Call it without hardware_lock
> from qla2xxx_dump_fw(). In the system error handler skip it for these
> adapters: it cannot sleep there, and unless the handler marks the
> adapter offline, it already schedules an ISP abort, whose
> qla82xx_abort_isp() and qla8044_abort_isp() handle the reset as they do
> when allow_cna_fw_dump is not set.
>
> Found with slockdep.
>
> Fixes: a1b23c5a1d17 ("[SCSI] qla2xxx: Read capture firmware dump on mailb=
ox timeout for ISP8044 and ISP82XX.")
> Signed-off-by: Sasha Levin <sashal@kernel.org>

[Severity: Low]
Should this also include a Fixes: tag for the qla2xxx_dump_fw() change?

Commit a1b23c5a1d17 ("[SCSI] qla2xxx: Read capture firmware dump on mailbox
timeout for ISP8044 and ISP82XX.") broke qla2x00_async_event(), where
hardware_lock was already held, while qla2x00_mailbox_command() still called
->fw_dump() unlocked.  The unconditional hardware_lock around ->fw_dump() in
qla2xxx_dump_fw() was introduced later by:

  Fixes: 8ae178760b23 ("scsi: qla2xxx: Simplify the functions for dumping f=
irmware")

> diff --git a/drivers/scsi/qla2xxx/qla_dbg.c b/drivers/scsi/qla2xxx/qla_db=
g.c
> index cdf7940eab538..709f44d857c1a 100644
> --- a/drivers/scsi/qla2xxx/qla_dbg.c
> +++ b/drivers/scsi/qla2xxx/qla_dbg.c
> @@ -731,6 +731,11 @@ void qla2xxx_dump_fw(scsi_qla_host_t *vha)
>  {
>  	unsigned long flags;
> =20
> +	if (IS_P3P_TYPE(vha->hw)) {
> +		vha->hw->isp_ops->fw_dump(vha);
> +		return;
> +	}
> +
>  	spin_lock_irqsave(&vha->hw->hardware_lock, flags);
>  	vha->hw->isp_ops->fw_dump(vha);
>  	spin_unlock_irqrestore(&vha->hw->hardware_lock, flags);

[Severity: Medium]
Can calling ->fw_dump() without hardware_lock introduce a data race on
ha->flags?

In struct qla_hw_data, isp82xx_no_md_cap and nic_core_reset_owner share the
same 32-bit bitfield word as mbox_int, mbox_busy, and eeh_busy.  C bitfield
writes compile to non-atomic read-modify-write sequences even with volatile.

With hardware_lock dropped and interrupts enabled, setting isp82xx_no_md_cap
in qla82xx_fw_dump() or qla8044_fw_dump() (or nic_core_reset_owner in
qla82xx_set_reset_owner()) can clobber concurrent updates made under
hardware_lock:

qla2xxx_dump_fw()
  qla82xx_fw_dump()
    load word 0 of ha->flags
    <hardirq>
      qla82xx_intr_handler()
        qla82xx_mbx_completion()
          ha->flags.mbox_int =3D 1
    store word 0 with
      isp82xx_no_md_cap =3D 1  <-- loses mbox_int =3D 1

Overwriting mbox_int drops the mailbox completion notification, leaving a
mailbox command stuck until it times out.  Taking hardware_lock around just
the ha->flags bitfield updates (or moving those flags out of the shared
bitfield) would avoid the race.

[Severity: Medium]
Can concurrent P3P callers of qla2xxx_dump_fw() now race on
scsi_block_requests() and scsi_unblock_requests()?

Previously hardware_lock serialized qla82xx_fw_dump() and qla8044_fw_dump().
Without a replacement mutex, two callers (such as a mailbox timeout in
qla2x00_mailbox_command() and a BSG loopback failure in
qla81xx_set_loopback_mode() on ISP8044) can run ->fw_dump() at the same tim=
e:

CPU0                              CPU1
qla2x00_mailbox_command()
  qla2xxx_dump_fw()
    qla8044_fw_dump()
      scsi_block_requests()
      ...waiting for reset...
                                  qla81xx_set_loopback_mode()
                                    qla2xxx_dump_fw()
                                      qla8044_fw_dump()
                                        scsi_block_requests()
                                        qla2x00_wait_for_chip_reset()
                                        scsi_unblock_requests()
                                          <-- unblocks queues mid-reset

Because shost->host_self_blocked is a boolean rather than a reference count,
the first caller to exit clears it and restarts host queues while the other
is still waiting on the chip reset, allowing SCSI I/O to be dispatched to an
adapter in reset.  Serializing P3P dumps with a mutex would prevent this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217130438.2742=
471-1-sashal@kernel.org?part=3D1
