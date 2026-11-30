Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796046943;
	b=jmaeA8k3T21lexbv2Ql/Y6dDP259I3OK2iaeCTxJWZcyFDJCmEO/s5PS+fkykLZjxv7b
	 JFSSWRnMvIn/o8u+8USUirf6UBuegjL6SrjLYgY8mAtasoHNjr0VAeZproOEVQVAmOkKJ
	 qjSyoHBPSJNX/qRAO33GZXo3WUpvBDow+kng+s8pCFWFdxePqOyPT8vMcsiwEDLmdsJ1t
	 POc1cKKjjR7u55nKZlA3J+SmlHG6egiEGqghh3d+zBR8GMF3yj9xICyV9UsJb0ou9dSTl
	 V/JzaW65oh+/EJq07ysGN/IB1Ilxn8CYiEaczig6Z773Woefwnh+jZax89il8zE3flg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796046943;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=PMiVv2ToD6klrmpSNhJ0TTBogMyD1PspCeAhYPhfOz8=;
	b=yaHAfZOoboNt5mMwKSijemWfn7A4vgSyGpWOLpF8Wn9fFn5CT6Y/iVWLIYSBELUei4S9
	 6m49qNjUksSdNcIUJiCqHHqKX8Qcj5Mu0dQZExMPUmw91ynAQJpYxBVaZBYmE0gBn8Hzl
	 8hD+ar4UDPIYjvSSqC0YpLHejxJolWk0jPzQAHLkCQu+Bn0IKAWwVAHNTruNwtUXpHbaJ
	 OLGT2+nYiGYfrvgLT8rh6eAJaKK1ssea/+ZQoJ+VJMnK9mcCrTvBQ4WGoaBgxzpnWW48p
	 9AtzTcbTUqVtr7TMnNxxzSFOyKxr4ygLv9oZEk4WkVlkxVuH0Cmk3JYFuUzEnbHGEbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FuUEUytG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82EC5606A31C
	for <linux-scsi@vger.kernel.org>; Mon, 30 Nov 2026 13:55:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FuUEUytG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1FDD71F000C1;
	Mon, 30 Nov 2026 13:55:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796046943;
	bh=PMiVv2ToD6klrmpSNhJ0TTBogMyD1PspCeAhYPhfOz8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=FuUEUytGYqQygHIWOyqNcQALVlAPdGrY2bB+QtWQGG4R/fsuPg6/JhloTn/v/3Z10
	 B1+cC+F1h6SU/i+VA6l9H+6s+pEhVZS4xJlgLs+4gMvTvL/sPZRTUPQKAXapKxC0N+
	 qoVN4LlNDs159Cc2hCeequNV3uUioq55agT3pN6yzKxPfsdsZAWlaqhRAltZ5TrQ2k
	 73vK9o2MJIc96l2O9SYU+P3+SaVziMes3MuAyEbF+/QvNJd9xn1MnyfZTaGQRvfl0Q
	 +9H67NYHrOKOmKAHz34wm1iT8S8/8EpURdK4KAVSGyyeXctob8wOPNwSnZrkA4Cc+r
	 kRIO81JOk1lNw==
Message-ID: <sashiko-outbox-241328@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 12/12] scsi: mpt3sas: Time out delayed not-responding
 device blocks
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jeff Layton" <jlayton@kernel.org>
Cc: linux-scsi@vger.kernel.org
In-Reply-To: <20261130-sas-abba-v5-12-487c39d1114f@kernel.org>
References: <20261130-sas-abba-v5-0-487c39d1114f@kernel.org>
 <20261130-sas-abba-v5-12-487c39d1114f@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 30 Nov 2026 13:55:42 +0000
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] scsi: mpt3sas: offline sdev unblocked without TUR via
  _scsih_block_io_device()
- [Medium] scsi: mpt3sas: _scsih_block_io_device() resets block_extends
  while still blocked
--

commit 726b1a93a28bd173eab435290e62be2f6c61a515
Author: Jeff Layton <jlayton@kernel.org>

scsi: mpt3sas: Time out delayed not-responding device blocks

This commit adds a per-device deadline and delayed work to expire
DELAY_NOT_RESPONDING device blocks so that sysfs scans cannot deadlock on
sas_host->lock or shost->scan_mutex waiting for the firmware event worker.

> diff --git a/drivers/scsi/mpt3sas/mpt3sas_scsih.c b/drivers/scsi/mpt3sas/=
mpt3sas_scsih.c
> index faba6e90243ae..455b0d9d0fd48 100644
> --- a/drivers/scsi/mpt3sas/mpt3sas_scsih.c
> +++ b/drivers/scsi/mpt3sas/mpt3sas_scsih.c

[ ... ]

> @@ -4350,6 +4517,8 @@ _scsih_ublock_io_device_wait(struct MPT3SAS_ADAPTER=
 *ioc, u64 sas_address,
>  		if (sas_target->sas_address !=3D sas_address ||
>  		    sas_target->port !=3D port)
>  			goto next;
> +		/* polling one device can outlast another's deadline */
> +		sas_device_priv_data->block_deadline =3D 0;
>  		if (sdev->sdev_state =3D=3D SDEV_OFFLINE) {
>  			sas_device_priv_data->block =3D 1;
>  			sas_device_priv_data->deleted =3D 0;

[Severity: Medium]
Can an SDEV_OFFLINE device end up unblocked to SDEV_RUNNING without passing
a TUR check if a DELAY_NOT_RESPONDING event arrives during
_scsih_ublock_io_device_wait()?

The first loop in _scsih_ublock_io_device_wait() moves every SDEV_OFFLINE
sdev on the target to SDEV_RUNNING and then SDEV_BLOCK with block =3D 1,
deleted =3D 0, and block_deadline =3D 0 before the second loop polls each L=
UN
with TURs outside ioc->block_lock:

drivers/scsi/mpt3sas/mpt3sas_scsih.c:_scsih_ublock_io_device_wait() {
    ...
		if (sdev->sdev_state =3D=3D SDEV_OFFLINE) {
			sas_device_priv_data->block =3D 1;
			sas_device_priv_data->deleted =3D 0;
			scsi_device_set_state(sdev, SDEV_RUNNING);
			scsi_internal_device_block_nowait(sdev);
		}
    ...
}

If a DELAY_NOT_RESPONDING event arrives for the handle during that polling
window, _scsih_block_io_device() sees block =3D=3D 1 and block_deadline =3D=
=3D 0 on
the formerly offline sdev, takes the early if (sas_device_priv_data->block)
branch before reaching the SDEV_OFFLINE check, increments block_seq, and
arms block_deadline.  __scsih_claim_block() then skips polling the sdev (or
_scsih_end_poll() bails out on block_seq mismatch without restoring
SDEV_OFFLINE if the TUR check fails), and when block_deadline expires,
_scsih_dnr_unblock_sdev() sets the device to SDEV_RUNNING untested.

[ ... ]

> @@ -4558,10 +4845,39 @@ _scsih_block_io_device(struct MPT3SAS_ADAPTER *io=
c, u16 handle)
>  			goto next;
>  		if (sas_device_priv_data->sas_target->handle !=3D handle)
>  			goto next;
> -		if (sas_device_priv_data->block)
> +		deadline =3D (jiffies + _scsih_dnr_block_timeout(ioc,
> +		    sas_device_priv_data->sas_target)) ?: 1;
> +		if (sas_device_priv_data->block) {
> +			if (!sas_device_priv_data->block_deadline) {
> +				/*
> +				 * The firmware event worker cleared the
> +				 * deadline to poll the device.  Make this a
> +				 * new block, which the worker leaves to its
> +				 * deadline and the firmware's next event.
> +				 */
> +				sas_device_priv_data->block_seq++;
> +				sas_device_priv_data->block_extends =3D 0;
> +				sas_device_priv_data->block_deadline =3D deadline;
> +				__scsih_dnr_unblock_work_by(ioc, deadline);
> +			} else if (sas_device_priv_data->block_extends <
> +				   MPT3SAS_DNR_BLOCK_MAX_EXTENDS) {
> +				/* a repeat DNR restarts the missing delay */
> +				sas_device_priv_data->block_extends++;
> +				sas_device_priv_data->block_deadline =3D deadline;
> +				__scsih_dnr_unblock_work_by(ioc, deadline);
> +			}
>  			goto next;
> +		}

[Severity: Medium]
Does resetting block_extends =3D 0 when block_deadline is 0 allow a flapping
drive to stay in SDEV_BLOCK past MPT3SAS_DNR_BLOCK_MAX_EXTENDS?

When a flapping link briefly reconnects and triggers
_scsih_ublock_io_device_wait() (or _scsih_ublock_io_all_device()), the
worker clears block_deadline =3D 0 while sas_device_priv_data->block is sti=
ll
1.  If the link drops again and emits DELAY_NOT_RESPONDING while the worker
is polling that sdev or an earlier LUN in the pass, this branch increments
block_seq, resets block_extends to 0, and sets a new block_deadline.
Because block_seq changed and block_deadline is non-zero, __scsih_claim_blo=
ck()
and _scsih_end_poll() do not unblock the sdev, so the sdev never leaves
SDEV_BLOCK yet its extension counter is reset on each flap cycle, allowing
it to stall scans for as long as the flapping continues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261130-sas-abba-v=
5-0-487c39d1114f@kernel.org?part=3D12
