Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798106571;
	b=NMk6M9M/mxjkp6JYiYrfZ4E6yB5opkdCzwbgSM3QoMpOGGNkedR4KCUmuLif7AxNkgLn
	 urOjuz3t6jVHckVy7+rM8PNWJOu7vb2nJSA0NEmv8737/V+NU00EVI7+enb6O3g0SgoWW
	 zXVm+mm9vPSjw712SwPntpFfxGjSK9w4DAbfGv3n0FsIX3MNK7hz6u1go3ACi1kNbCbaU
	 RHIl0Jnh+auiaR3V82hEfGH5hgaCtNmHgZVtEMYc2F8zyk5EnS2gGCoRWPJcoQTd/Lc5r
	 0RaCtfQbT66FzRf0ShF3XQQsBwsPoG9ev8mpZ6DAh14/W6CPdXh9hEpvARelIQv7yXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798106571;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=zm+HmxHvLf1wFM50A/9hpwzJJ1pjiscAhH8wz+xQM68=;
	b=JUZgMxvcQEeDjuJomfCWIYcKwnJmUjHUpHt8m4rWT7iEZtHtrznaGoxtUT6LdtkHon3l
	 P3uTNqir6M6x0tY4B0F0yZNSkEyI3IYgH8cOI9JI4UTEvpBiDHhViRkNyQJnh0kXk6scG
	 AZxUuKPrjlsh+qZu97KZvIcyzB+/6YBkrm+Ib3I4NoVAAUQpWJnb5KAsbU4SjAVAr0IAA
	 VXCIutPwBM390ZuH0M0uvb2F4W+KCURurvGfpxTR/3Nw7kj5r5mfkNIiEjEnRXGHG1fqM
	 KPS6YtOh8MtZARPJZEBppKqFOA2DYxaFo1PjMKWKS+7ksG5IrSp9E1B1mtcgEXy8ACw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M+OobTBZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2ABBE606A31A;
	Thu, 24 Dec 2026 10:02:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M+OobTBZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C83D91F000D9;
	Thu, 24 Dec 2026 10:02:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798106571;
	bh=zm+HmxHvLf1wFM50A/9hpwzJJ1pjiscAhH8wz+xQM68=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=M+OobTBZtp3fk7sI45+liJLJPQsLLVP3Yfl4WRDn/bpO2Zf9kQbUN+LeTzrPI//k4
	 fDB9rkp0mTyqbXKZmndr+5Oie4MkE7y1PqFdqIAUpB8Hy6BZn74Z65ybEsloS9oxBz
	 W0l2jK3+cT5C2SDOUE3Erg78M9h3YZrY0QoxKcYSDBef+T++MIhFz7s7dd4tlvR/Z5
	 qNVDaF8jciR8ctwV5iCQX/ExL9+1UuZoxPu7LHGi0gNJH6TS6ak/oZlmwxbn/UdICg
	 jtYGAnxmVUCSyho8mMKtOl8zmNQwAofEhyfJe/+g49eNdWqwK6Oq5BW7R99LB6DRQk
	 P55dFoLCr41aA==
Message-ID: <sashiko-outbox-287172@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/2] ata: libata-scsi: avoid stalls when switching
 between PMP links
Reply-To: sashiko-reviews@lists.linux.dev
To: "David Dreschner" <kernel-2026@dreschner.net>
Cc: linux-ide@vger.kernel.org, linux-scsi@vger.kernel.org, dlemoal@kernel.org, cassel@kernel.org
In-Reply-To: <20261224094406.3659364-3-kernel-2026@dreschner.net>
References: <20261224094406.3659364-1-kernel-2026@dreschner.net>
 <20261224094406.3659364-3-kernel-2026@dreschner.net>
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
Date: Thu, 24 Dec 2026 10:02:50 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] scsi: sdev->device_blocked underflow racing
  scsi_device_run_queue()
- [Medium] ata: ata_scsi_run_deferred_links() ignores ap->excl_link and
  wakes all links
- [Medium] ata: lost wakeup racing ATA_PFLAG_PORT_DEFERRED with
  scsi_set_blocked()
- [Low] ata: double ata_scsi_queuecmd() dispatch on initial
  ATA_DEFER_PORT
--

commit a24442e6909c7d4415de6fea283fe7cf2a47a5b8
Author: David Dreschner <kernel-2026@dreschner.net>

ata: libata-scsi: avoid stalls when switching between PMP links

This commit records when a command is deferred with ATA_DEFER_PORT, returns
SCSI_MLQUEUE_DEVICE_BUSY instead of SCSI_MLQUEUE_HOST_BUSY, and reruns the
queues of the other PMP links via scsi_device_run_queue() when the port
becomes idle.

> diff --git a/drivers/ata/libata-scsi.c b/drivers/ata/libata-scsi.c
> index cd3d9731dd4fe..6322bb6c1388a 100644
> --- a/drivers/ata/libata-scsi.c
> +++ b/drivers/ata/libata-scsi.c
> @@ -1831,6 +1831,40 @@ enum scsi_timeout_action ata_scsi_requeue_deferred=
_qc(struct ata_port *ap,
>  	return action;
>  }
> =20
> +static void ata_scsi_run_link_queue(struct ata_link *link)
> +{
> +	/* Cleared under ap->lock before the sdev is freed. */
> +	struct scsi_device *sdev =3D link->device[0].sdev;
> +
> +	if (sdev)
> +		scsi_device_run_queue(sdev);
> +}

[Severity: Medium]
Can scsi_device_run_queue() race with scsi_dev_queue_ready() and underflow
sdev->device_blocked to -1?

scsi_device_run_queue() from commit "scsi: core: Add scsi_device_run_queue(=
)"
unconditionally clears sdev->device_blocked with atomic_set().  While a
deferred link is idle, another CPU can pass the zero check in
scsi_dev_queue_ready() and decrement after the reset:

CPU0 (target link)                CPU1 (completing link)
scsi_dev_queue_ready()
  sbitmap_get()  (busy =3D=3D 1)
  atomic_read(device_blocked) !=3D 0
  scsi_device_busy() > 1 -> false
                                  ata_scsi_run_deferred_links()
                                    scsi_device_run_queue()
                                      atomic_set(device_blocked, 0)
  atomic_dec_return(device_blocked)  <-- underflows 0 to -1

Because scsi_dev_queue_ready() tests !atomic_read(&sdev->device_blocked)
rather than <=3D 0, -1 is treated as still blocked.  Concurrent NCQ commands
then fail the scsi_device_busy(sdev) > 1 check and throttle the device to
queue depth 1 until a command finishes in scsi_finish_command().

Using atomic_dec_if_positive() and checking <=3D 0 in scsi_dev_queue_ready()
would avoid the underflow.

> +
> +/*
> + * If the port is idle and a command was refused with ATA_DEFER_PORT, ru=
n the
> + * queues of all links other than @link, which just completed a command.=
 Start
> + * with the links after it: a fixed order could starve the last links.
> + */
> +static void ata_scsi_run_deferred_links(struct ata_link *link)
> +{
> +	struct ata_port *ap =3D link->ap;
> +	struct ata_link *other;
> +
> +	if (!(ap->pflags & ATA_PFLAG_PORT_DEFERRED) || ap->nr_active_links)
> +		return;
> +
> +	ap->pflags &=3D ~ATA_PFLAG_PORT_DEFERRED;
> +
> +	ata_for_each_link(other, ap, EDGE) {
> +		if (other->pmp > link->pmp)
> +			ata_scsi_run_link_queue(other);
> +	}
> +	ata_for_each_link(other, ap, EDGE) {
> +		if (other->pmp < link->pmp)
> +			ata_scsi_run_link_queue(other);
> +	}
> +}

[Severity: Medium]
Should ata_scsi_run_deferred_links() check ap->excl_link instead of waking
every other attached link?

When sata_pmp_qc_defer_cmd_switch(), mv_qc_defer(), or sil24_qc_defer() sets
ap->excl_link, only that link can issue next, and on sata_mv and sata_sil24
it can be the completing link itself.  Waking all other busy disks makes th=
em
contend on ap->lock, translate a command, hit ATA_DEFER_PORT, and requeue.

On idle PMP links, scsi_device_run_queue() -> blk_mq_run_hw_queue() also
acquires each idle disk's q->queue_lock while ap->lock (host->lock by
default) is held in hardirq context, adding up to 14 nested lock acquisitio=
ns
per link switch and delaying sibling SATA ports.

Waking only ap->excl_link when set, or tracking deferred links in a bitmask,
would avoid both the wasted wakeups and the idle-link lock overhead.

[ ... ]

> @@ -1958,7 +1994,9 @@ static int ata_scsi_qc_issue(struct ata_port *ap, s=
truct ata_queued_cmd *qc)
>  		ret =3D SCSI_MLQUEUE_DEVICE_BUSY;
>  		goto free_qc;
>  	case ATA_DEFER_PORT:
> -		ret =3D SCSI_MLQUEUE_HOST_BUSY;
> +		/* Block only this device, not the one using the port. */
> +		ap->pflags |=3D ATA_PFLAG_PORT_DEFERRED;
> +		ret =3D SCSI_MLQUEUE_DEVICE_BUSY;
>  		goto free_qc;

[Severity: Medium]
Can setting ATA_PFLAG_PORT_DEFERRED under ap->lock race with
scsi_set_blocked() and lose the wakeup?

ata_scsi_queuecmd() drops ap->lock before scsi_queue_rq() calls
scsi_set_blocked() and before blk_mq_dispatch_rq_list() splices the request
back onto hctx->dispatch.  If the active link completes in that window,
ata_scsi_run_deferred_links() consumes the flag too early:

CPU0 (deferred link)              CPU1 (active link)
__blk_mq_sched_dispatch_requests()
  splice rq off hctx->dispatch
  mark BLK_MQ_S_SCHED_RESTART
ata_scsi_queuecmd()
  ap->pflags |=3D PORT_DEFERRED
  spin_unlock(ap->lock)
                                  __ata_qc_complete()
                                    nr_active_links -> 0
                                    ata_scsi_run_deferred_links()
                                      clear PORT_DEFERRED
                                      scsi_device_run_queue()
                                        device_blocked =3D 0
                                        hctx->dispatch empty -> no-op
scsi_set_blocked()  <-- re-sets device_blocked =3D 1
splice rq back to hctx->dispatch
blk_mq_delay_run_hw_queue()  <-- 3 ms stall on idle port

Because BLK_MQ_S_SCHED_RESTART is still set, blk_mq_dispatch_rq_list() falls
back to BLK_MQ_RESOURCE_DELAY, leaving the port idle for 4 to 8 ms at HZ=3D=
250.
If another request on the same link starts before CPU0 runs
scsi_set_blocked(), the late write also re-blocks the active link.

[Severity: Low]
Does returning SCSI_MLQUEUE_DEVICE_BUSY cause every fresh ATA_DEFER_PORT on
an idle sibling link to dispatch twice back-to-back?

Previously, SCSI_MLQUEUE_HOST_BUSY set shost->host_blocked =3D 1, so the
immediate blk-mq retry stopped in scsi_host_queue_ready() while the other
link was active.  Now scsi_set_blocked() sets sdev->device_blocked to
sdev->max_device_blocked, which ata_scsi_sdev_config() initializes to 1.

Because the deferred link has no in-flight commands (scsi_device_busy() =3D=
=3D 1),
scsi_dev_queue_ready() decrements device_blocked from 1 to 0 on the immedia=
te
retry and invokes ata_scsi_queuecmd() a second time, repeating ap->lock
acquisition and command translation before BLK_MQ_S_SCHED_RESTART stops it.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224094406.3659=
364-1-kernel-2026@dreschner.net?part=3D2
