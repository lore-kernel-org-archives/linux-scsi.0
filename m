Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917691;
	b=ntcouKRqMUpmMwDMoE0QlVLHEbnLpqfKBBIvU7ZZ92WpL+c9TmXQERqCMTgxUNVYKdit
	 Jx8i0p7R7/aWCswfUQlS9at+FSxc3SPW3vQbJ9/Hh0aUW3PnW5dHXMs1iI9njTg8Ijwpm
	 My9ayZBaCnvZHgv9QUQyE/dvmU7XbIkQT+EVnvgXlcR67JUTEi55ZjJiLxfz6D20w+FTQ
	 nKMIVQ658OMPsSVrXHbwD2/icWH71mKEM0HrMdyfbT7RMZLal584cqtnf+7RYnRU7agzG
	 UbwnNNkYcxlLc/IFlXbCm/fluMiqSnBJD2dLKqF9B02xBjuOVygjHc+woWK34ZoE74w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917691;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=yTnmFqUCBjKMhwyZr/fR1UZEM8qXw+shLdLlL3jjqjw=;
	b=ZuBzTGo1n2XTD5SNrK4eZd1nbCTKXvhXaeYwyBdebWDmDdJrcl9aEz8D5SZlNN/ym+4T
	 O5lkbiFxUmBA4H/U5Limt5Ug+FSi2S3tZCm/XWCpfLy0a33kTgYYZERHj01HYkNPR5F/J
	 jzfWuXUos+d5o4+46Tock/GNs/AftIceVbuas89AL5/vP3/AIVs/PaxBjakP9B6hREzrm
	 BZeQXY9L4cIEBN8MSJcw+lQFGhjbmWRR2x9TCrvGVVOdwDILQ5LrhvkaW0f8D+5rfnPu3
	 NEtCcBJFiymPV7rMjQdjRzJCLK3DhWVTy4ybn90zRpLBk5r+p3eG8eWp6A3h5TbnYPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aibHKcZW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA873606A31A
	for <linux-scsi@vger.kernel.org>; Thu, 10 Dec 2026 15:48:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aibHKcZW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6DA131F00936;
	Thu, 10 Dec 2026 15:48:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796917691;
	bh=yTnmFqUCBjKMhwyZr/fR1UZEM8qXw+shLdLlL3jjqjw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=aibHKcZWoeBgKFPYiWYYnKbYMeHIYGnF0U4NGSsXOj0cpevXeuvLXjQkvYjf69rGq
	 CM4QcRQ44rDg8J0gBKu2CZMEl9NHRwgcicBrCYXO+B2fUgZKnw2tw75iaKOyY2GjeP
	 weKS3mvDa5ZO/z9NzcjxyMKJ8w1M/NBUVToaaKcUBMXltDUdLJZRupS9C9jMdkk+B6
	 EaY59oO9pUJ6h0XoJ83MCfJoWiNVCbQsLqU2lTP56PIxegyT29l+149uaC1eCKSbJ9
	 SltRmMYkFOwhBGu/LXvx8YPS7cYj5d0l38HvmRuP33xJ3RayoyVwBUr4a1UKmPJcCq
	 vdhnYfVIIQkLA==
Message-ID: <sashiko-outbox-261506@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 09/12] scsi: qla2xxx: Unlink GNL fcports on PCI error
 and update
Reply-To: sashiko-reviews@lists.linux.dev
To: "Nilesh Javali" <njavali@marvell.com>
Cc: linux-scsi@vger.kernel.org
In-Reply-To: <20261210151606.843445-10-njavali@marvell.com>
References: <20261210151606.843445-1-njavali@marvell.com>
 <20261210151606.843445-10-njavali@marvell.com>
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
Date: Thu, 10 Dec 2026 15:48:11 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] scsi: qla2xxx: concurrent gnl_entry unlink races
  qla24xx_async_gnl_sp_done()
- [High] scsi: qla2xxx: abort/free GNL unlink leaks FCF_ASYNC_ACTIVE on
  waiters
- [Medium] scsi: qla2xxx: qla_pci_error_cleanup() strands
  FCF_ASYNC_ACTIVE on GNL waiters
- [Low] scsi: qla2xxx: Fixes trailer cites unknown commit SHA
  81baae0c71b2
--

commit 4396b19a7d156db99a477bc6ef8d7ebcef012788
Author: Nilesh Javali <njavali@marvell.com>

> scsi: qla2xxx: Unlink GNL fcports on PCI error and update
>
> Paths that clear FCF_ASYNC_SENT without dropping gnl_entry leave
> stale queue membership or FCF_ASYNC_ACTIVE after a slot reset or
> rport update. qla_pci_error_cleanup() did not mirror
> qla2x00_abort_isp_cleanup(). qla2x00_update_fcport() did not unlink
> or clear async active.
>
> Match abort_isp_cleanup() in qla_pci_error_cleanup(). In
> qla2x00_update_fcport(), unlink gnl_entry under sess_lock and
> clear FCF_ASYNC_ACTIVE.
>
> Fixes: 81baae0c71b2 ("scsi: qla2xxx: Do not requeue a linked GNL fcport")
> Cc: stable@vger.kernel.org
> Reported-by: Sashiko <sashiko-dev@google.com>
> Signed-off-by: Nilesh Javali <njavali@marvell.com>

[Severity: Low]
The Fixes: tag references a commit hash that does not exist in the
repository.  It looks like a pre-rebase hash for the earlier commit
"scsi: qla2xxx: Do not requeue a linked GNL fcport" in this series; this
change should probably be folded into that patch or drop the unresolvable
Fixes: tag.

> diff --git a/drivers/scsi/qla2xxx/qla_init.c b/drivers/scsi/qla2xxx/qla_i=
nit.c
> index cbe0bf6719660..ee7fa5ef6126f 100644
> --- a/drivers/scsi/qla2xxx/qla_init.c
> +++ b/drivers/scsi/qla2xxx/qla_init.c
> @@ -6348,7 +6348,12 @@ qla2x00_update_fcport(scsi_qla_host_t *vha, fc_por=
t_t *fcport)
> =20
>  	qla2x00_set_fcport_disc_state(fcport, DSC_UPD_FCPORT);
>  	fcport->login_retry =3D vha->hw->login_retry_count;
> -	fcport->flags &=3D ~(FCF_LOGIN_NEEDED | FCF_ASYNC_SENT);
> +
> +	spin_lock_irqsave(&vha->hw->tgt.sess_lock, flags);
> +	list_del_init(&fcport->gnl_entry);
> +	fcport->flags &=3D ~(FCF_LOGIN_NEEDED | FCF_ASYNC_SENT |
> +	    FCF_ASYNC_ACTIVE);
> +	spin_unlock_irqrestore(&vha->hw->tgt.sess_lock, flags);
> =20
>  	spin_lock_irqsave(&vha->work_lock, flags);
>  	fcport->deleted =3D 0;

[Severity: High]
Can unlinking fcport->gnl_entry here race with qla24xx_async_gnl_sp_done()
and trap it in an infinite loop?

qla24xx_async_gnl_sp_done() splices vha->gnl.fcports onto a local stack
list h, drops sess_lock, and then walks h with list_for_each_entry_safe():

drivers/scsi/qla2xxx/qla_init.c:qla24xx_async_gnl_sp_done() {
	...
	if (!list_empty(&vha->gnl.fcports))
		list_splice_init(&vha->gnl.fcports, &h);
	spin_unlock_irqrestore(&vha->hw->tgt.sess_lock, flags);

	list_for_each_entry_safe(fcport, tf, &h, gnl_entry) {
		spin_lock_irqsave(&vha->hw->tgt.sess_lock, flags);
		list_del_init(&fcport->gnl_entry);
		fcport->flags &=3D ~(FCF_ASYNC_SENT | FCF_ASYNC_ACTIVE);
		spin_unlock_irqrestore(&vha->hw->tgt.sess_lock, flags);
		ea.fcport =3D fcport;

		qla24xx_handle_gnl_done_event(vha, &ea);
	}
	...
}

Because qla2x00_update_fcport() can run concurrently from
qla_register_fcport_fn() on system_dfl_wq while qla24xx_async_gnl_sp_done()
is draining h, the prefetched next entry tf can be unlinked mid-loop:

CPU0 (qla24xx_async_gnl_sp_done)     CPU1 (qla2x00_update_fcport)
lock(&sess_lock)
list_splice_init(&vha->gnl.fcports, &h)
unlock(&sess_lock)
list_for_each_entry_safe(..., &h)
  /* fcport =3D A, prefetched tf =3D B */
  qla24xx_handle_gnl_done_event(A)
                                     lock(&sess_lock)
                                     list_del_init(&B->gnl_entry)
                                     unlock(&sess_lock)
  /* fcport =3D B; tf =3D next(B) =3D=3D B */
  <-- loops forever on B

After list_del_init(&B->gnl_entry), B->gnl_entry.next points to itself, so
CPU0 spins forever on B in IRQ, softirq, or workqueue context, leaking
sp->cmd_kref and stranding any remaining entries on h.  If a concurrent
qla24xx_async_gnl() re-adds B to vha->gnl.fcports before CPU0 advances,
CPU0 walks onto vha->gnl.fcports without sess_lock and treats the list head
inside struct scsi_qla_host as an fc_port_t, corrupting host memory.

The newly added list_del_init(&fcport->gnl_entry) calls in
qla_pci_error_cleanup() have the same race against an active
qla24xx_async_gnl_sp_done().  Popping entries one at a time from h with
list_first_entry_or_null() under sess_lock in qla24xx_async_gnl_sp_done()
would avoid this.

> diff --git a/drivers/scsi/qla2xxx/qla_os.c b/drivers/scsi/qla2xxx/qla_os.c
> index 3596403403f6b..2940e4c6fccf0 100644
> --- a/drivers/scsi/qla2xxx/qla_os.c
> +++ b/drivers/scsi/qla2xxx/qla_os.c
> @@ -8096,16 +8096,30 @@ static void qla_pci_error_cleanup(scsi_qla_host_t=
 *vha)
>  	spin_unlock_irqrestore(&ha->vport_slock, flags);
> =20
>  	/* Clear all async request states across all VPs. */
> -	list_for_each_entry(fcport, &vha->vp_fcports, list)
> +	spin_lock_irqsave(&ha->tgt.sess_lock, flags);
> +	list_for_each_entry(fcport, &vha->vp_fcports, list) {
>  		fcport->flags &=3D ~(FCF_LOGIN_NEEDED | FCF_ASYNC_SENT);
> +		fcport->scan_state =3D 0;
> +		list_del_init(&fcport->gnl_entry);
> +	}
> +	vha->gnl.sent =3D 0;
> +	spin_unlock_irqrestore(&ha->tgt.sess_lock, flags);
> =20
>  	spin_lock_irqsave(&ha->vport_slock, flags);
>  	list_for_each_entry_safe(vp, tvp, &ha->vp_list, list) {
>  		if (vp->vp_idx && !vp->flags.delete_progress) {
>  			atomic_inc(&vp->vref_count);
>  			spin_unlock_irqrestore(&ha->vport_slock, flags);
> -			list_for_each_entry(fcport, &vp->vp_fcports, list)
> -				fcport->flags &=3D ~(FCF_LOGIN_NEEDED | FCF_ASYNC_SENT);
> +
> +			spin_lock_irqsave(&ha->tgt.sess_lock, flags);
> +			list_for_each_entry(fcport, &vp->vp_fcports, list) {
> +				fcport->flags &=3D ~(FCF_LOGIN_NEEDED |
> +				    FCF_ASYNC_SENT);
> +				list_del_init(&fcport->gnl_entry);
> +			}
> +			vp->gnl.sent =3D 0;
> +			spin_unlock_irqrestore(&ha->tgt.sess_lock, flags);
> +
>  			spin_lock_irqsave(&ha->vport_slock, flags);
>  			/*
>  			 * Read the list while vref is still held.

[Severity: Medium]
Does unlinking fcport->gnl_entry here without clearing FCF_ASYNC_ACTIVE
permanently strand coalesced GNL waiters on both the base port and vports?

When a second port coalesces onto an in-flight GNL in qla24xx_async_gnl(),
qla24xx_post_gnl_work() has set FCF_ASYNC_ACTIVE on it, and it has no SRB
of its own.  It relies on staying linked on vha->gnl.fcports (or
vp->gnl.fcports) so qla24xx_async_gnl_sp_done() clears FCF_ASYNC_ACTIVE.

Once qla_pci_error_cleanup() detaches gnl_entry without clearing
FCF_ASYNC_ACTIVE, qla24xx_async_gnl_sp_done() never visits that waiter.
After PCI recovery, qla24xx_fcport_handle_login() and qla2x00_relogin()
see FCF_ASYNC_ACTIVE still set, permanently skip login for the port, and
keep re-arming RELOGIN_NEEDED indefinitely.

[Severity: High]
Does the same FCF_ASYNC_ACTIVE leak also affect qla2x00_abort_isp_cleanup()
and qlt_free_session_done() from earlier commit "scsi: qla2xxx: Do not
requeue a linked GNL fcport"?

Both paths unlink gnl_entry while clearing only FCF_ASYNC_SENT (and
FCF_LOGIN_NEEDED in qla2x00_abort_isp_cleanup()).  In
qla2x00_abort_isp_cleanup(), gnl_entry is unlinked before
qla2x00_abort_all_cmds() invokes qla24xx_async_gnl_sp_done(), leaving
coalesced waiters on base and virtual ports with FCF_ASYNC_ACTIVE stuck
set.  In qlt_free_session_done(), the reusable sess stays on
vha->vp_fcports with FCF_ASYNC_ACTIVE set while RELOGIN_NEEDED is armed,
which prevents the port from ever logging back in.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210151606.8434=
45-1-njavali@marvell.com?part=3D9
