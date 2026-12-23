Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798021597;
	b=4TwUK96PFLMYj9SlOPAveOHapOSG9oSlznPmVIb+PteahL1TwX3kqbVvlkJmzol19EKp
	 qc+8mO8MiXRc6YtvTnZ5ANh5xc9+/H/Q1iKuxLZapuJPbu5DqU6DoIhJ1qfF6TI1lNCbr
	 pU4d32baYn60BsTonzWr64fPUxiWaeJ5j9l3ShjNawumihXCk+zo6w/0h0tBpRkAxL4Qe
	 9assg/O0wpOkPm3KJnDndgaT2GgC3M5NXF3s6KVhLDq6UAV39yh5Me2Re5iu2x0RxDVeq
	 bnl8U/ar1bBCjaOH9DojevX1iNUby63/zrsrDHbT1q+rh35b6bhABpOjro0DwCuF5+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798021597;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=/cLAOcb1zO4QDKNO1etERabSWTIi9cKjzvXQIIbXoQ0=;
	b=NxMPylO9mWa+5kuCSzZpqZF6VU0kBx2qdTEKE9iJB3Kf0CTuL+Cr/8awMrUdnbXeerkm
	 jY80J+4whwI3VprNA/K55J30SpnTIzzDgduuWtLEwPlMaE464vB4ufLy/0nwUvsioTXTT
	 GbgJBtl6HA8bts2CAEw32nSgzR4EFGjkr6beFce79gNRimVFYS7B4+KLFgvVDV9Wbbilr
	 I4AyWV0j+qEfbzC/USc3s3ji12PNT+65m4kHZUWCsl1Y8w96Gx36bhgtEjwO0P4idJ07P
	 WkwOPVZ9qcc0N+Ra+LDOKF3vCzq5VKNGPijBwEtQuLe/nSzMdkqoVhLa5ROBEeikhCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hCu9qKix;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 471F4606A337
	for <linux-scsi@vger.kernel.org>; Wed, 23 Dec 2026 10:26:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hCu9qKix
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0F2A11F000D9;
	Wed, 23 Dec 2026 10:26:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798021597;
	bh=/cLAOcb1zO4QDKNO1etERabSWTIi9cKjzvXQIIbXoQ0=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=hCu9qKixpsU0GhapovvfitQ4kVm/wHTFOkR/jTLQ6+l6ciGzGkDFMT21ZMfiX0JGi
	 ABdlJ3Rq3ECerynrTXosBmBoULa7hi+waswUCM4dwme9v6TvyxYI11ggYvJxkHhiRH
	 25m21re9pRFH6Kjo9xexge2DJ85sDP1WeVVn2qjP9PjIk1n9l0OVWP5THYuH2/ZlRz
	 mRtmJIiDkk8ll5IdUxx0aIawuXIJJ/bETjbHGI3xa+nkk8ppv8ORtBPBKwxWkDZBpb
	 yeMRQq+N8lOT70D/SnO32TR9G+4vgeDPwO7wUsGJBVZqoo7rOmEhri7W3yZYkCEA64
	 euHLzObJ+g9GA==
Message-ID: <sashiko-outbox-285918@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 07/12] scsi: megaraid_sas: embed hotplug work in the
 instance to fix aen_event leak
Reply-To: sashiko-reviews@lists.linux.dev
To: "Sweeti Vandure" <sweeti.vandure@broadcom.com>, linux-scsi@vger.kernel.org
In-Reply-To: <20261223182216.16251-8-sweeti.vandure@broadcom.com>
References: <20261223182216.16251-1-sweeti.vandure@broadcom.com>
 <20261223182216.16251-8-sweeti.vandure@broadcom.com>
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
Date: Wed, 23 Dec 2026 10:26:36 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] scsi: megaraid_sas: hang and stale aen_cmd when cancelling
  hotplug_work
--

commit 3316523def17cc3a879c976b7797297c63244d1d
Author: Sweeti Vandure <sweeti.vandure@broadcom.com>

scsi: megaraid_sas: embed hotplug work in the instance to fix aen_event leak

This commit embeds hotplug_work in struct megasas_instance instead of
allocating a megasas_aen_event per AEN, and cancels hotplug_work in
megasas_suspend() and megasas_detach_one() both after controller shutdown
and again after interrupts are destroyed.

> diff --git a/drivers/scsi/megaraid/megaraid_sas_base.c b/drivers/scsi/meg=
araid/megaraid_sas_base.c
> index 63df00d0259a9..7a6ffb0d529af 100644
> --- a/drivers/scsi/megaraid/megaraid_sas_base.c
> +++ b/drivers/scsi/megaraid/megaraid_sas_base.c

[ ... ]

> @@ -7809,12 +7799,8 @@ megasas_suspend(struct device *dev)
>  	megasas_flush_cache(instance);
>  	megasas_shutdown_controller(instance, MR_DCMD_HIBERNATE_SHUTDOWN);
> =20
> -	/* cancel the delayed work if this work still in queue */
> -	if (instance->ev !=3D NULL) {
> -		struct megasas_aen_event *ev =3D instance->ev;
> -		cancel_delayed_work_sync(&ev->hotplug_work);
> -		instance->ev =3D NULL;
> -	}
> +	/* stop any pending or running hotplug work */
> +	cancel_delayed_work_sync(&instance->hotplug_work);
> =20
>  	tasklet_kill(&instance->isr_tasklet);
> =20
> @@ -7823,6 +7809,9 @@ megasas_suspend(struct device *dev)
> =20
>  	megasas_destroy_irqs(instance);
> =20
> +	/* no AEN completion can requeue the work now */
> +	cancel_delayed_work_sync(&instance->hotplug_work);
> +
>  	if (instance->msix_vectors)
>  		pci_free_irq_vectors(instance->pdev);

[Severity: High]
Can calling cancel_delayed_work_sync(&instance->hotplug_work) after
megasas_shutdown_controller() and megasas_destroy_irqs() deadlock suspend
and leave a stale instance->aen_cmd?

Previously, megasas_aen_polling() cleared instance->ev on entry, so suspend
skipped cancel_delayed_work_sync() for an already-running worker.  Now
cancel_delayed_work_sync() waits unconditionally while megasas_aen_polling()
never checks instance->unload and continues issuing DCMDs to a hibernated
controller:

CPU0                         kworker
megasas_suspend()
  megasas_shutdown_controller()
                             megasas_aen_polling()
                               megasas_update_device_list()
                                 megasas_get_ld_vf_affiliation()
                                   megasas_issue_blocked_cmd(..., 0)
                                     wait_event(...)  <-- sleeps forever
  cancel_delayed_work_sync()  <-- deadlocks

On SR-IOV adapters, megasas_get_ld_vf_affiliation_111() and
megasas_get_ld_vf_affiliation_12() pass a zero timeout to
megasas_issue_blocked_cmd(), so wait_event() sleeps forever with the
controller shut down or interrupts destroyed.  On non-SR-IOV adapters,
DCMDs from megasas_aen_polling() stall suspend for 180 seconds and trigger
megaraid_sas_kill_hba() on MFI_SERIES.

Even for events without update DCMDs, megasas_aen_polling() still calls
megasas_register_aen() once instance->aen_cmd is NULL, leaking a command
slot and leaving a stale instance->aen_cmd that causes megasas_resume() ->
megasas_start_aen() -> megasas_register_aen() to return early without
re-registering AEN with resumed firmware.

megasas_detach_one() has the same cancel placement after controller shutdown
and megasas_destroy_irqs(), and also runs scsi_remove_host() beforehand so
megasas_aen_polling() can scan or remove devices on a removed host.

Checking instance->unload in megasas_aen_polling() and cancelling
hotplug_work before megasas_shutdown_controller() (and before
scsi_remove_host() in megasas_detach_one()) would avoid both the hang and
post-shutdown AEN re-registration.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223182216.1625=
1-1-sweeti.vandure@broadcom.com?part=3D7
