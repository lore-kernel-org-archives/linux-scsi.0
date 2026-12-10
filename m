Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917501;
	b=zVmOFLAZvD+bs/gVQTfD3jPhLJxzBM8eqsx6pQIoJVWh0K9crVQf1HpwZdGXfncgt5X0
	 GQAGvkAqNsiPzY7CLDOGZPUKfcJmR35S0pWbXSYAlWk8U4grV87yUM3a/kGYbFLYTd9dz
	 Sflq6df7isS4zmSKu0SFE4klt/tBc1rbjL4PbXKnZIY+oUkLavDI5xN3l5AOJrZtQcPEP
	 tXanqIqOs1jEXNqyZ9dyfvSD9FewZsvHNBJL0p2bohdtQzQ82WjUBjdIbl6+4Hh3zckbA
	 cqiAUv+zKL6tLd7sheY4/I1wzrcYpS9IfPqoEuNOjM2Bk4DfJMuM7ocTKnMBB0fIUkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917501;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=jDy+clY9kOctCn0rwMYkwYTaLCg7GyprOwLwU4f+Rao=;
	b=zh9AwJuD5s+Sdgiidbq/Mg+g1oW7yGDfyzF9jPwRb72NXbRk6O+iDyb/PjgUPHdSBaKX
	 9wzJyWkzvOuFgaHeuXA7YXaHWtskErbQxJ9pEogxonsWfD7OW7390CITjqlXFugniCZjD
	 SA6rexdKhqhSu5+2IHplYjH3pCAV3Mlt63m0pGmnhqbg7Pu2kNT18uAWpofHGWFewqfWm
	 CTvjdvXtx0Cb8w5SNPjox9QJvmZ9SfZLyQrLkQny74alW2o6BtTtyCR/v60KlFLu7NPpa
	 PJ+aXi9idRUq0/bZVdzEJpCAn0cvEr/T02GDIU73mlsSPtgFaEu7m9wYTZPZDFsTDqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g2FbTo9+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21D3C606A329
	for <linux-scsi@vger.kernel.org>; Thu, 10 Dec 2026 15:45:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g2FbTo9+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A1AB21F00A13;
	Thu, 10 Dec 2026 15:45:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796917500;
	bh=jDy+clY9kOctCn0rwMYkwYTaLCg7GyprOwLwU4f+Rao=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=g2FbTo9+iv/zYCuF7y8lh32nwFGMIZhlSkYkAOGrj9Q5qXeG8CX7nSkfdQGRETkK0
	 y6JF78LYlDRm7v+qkH2iJhQt6ODaKflIuGIymZALyXZ27gXgJCSxynBd95fJceXCjC
	 h7fyrzCh0m2XP9e67vZwWE8CFpYXzAu/sqcZuRufBwqAsBrKo3QL36QJASlNLySWYs
	 SF0vAXWOxOfVn4C8qFNlUy/RIgSeoyyIXPRBgGjexL1uRKZWznW0zKCZx1vESGTWtK
	 cDXa6F7Dr9N/glD7Jlv0jHlTRtXVyWR7PvIswdSvSLxaZ6Ipo4m3ayO6ga9vpavIQ8
	 TgGmAKfkk8HWQ==
Message-ID: <sashiko-outbox-261494@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 10/12] scsi: qla2xxx: Free fabric scan SRB if defer
 unmap fails
Reply-To: sashiko-reviews@lists.linux.dev
To: "Nilesh Javali" <njavali@marvell.com>
Cc: linux-scsi@vger.kernel.org
In-Reply-To: <20261210151606.843445-11-njavali@marvell.com>
References: <20261210151606.843445-1-njavali@marvell.com>
 <20261210151606.843445-11-njavali@marvell.com>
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
Date: Thu, 10 Dec 2026 15:44:59 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] scsi: qla2xxx: dma_free_coherent() called in IRQ via
  qla2x00_irq_free_ct_sp()
- [Medium] scsi: qla2xxx: UAF of vha in qla_async_scan_sp_done() after
  releasing SRB
- [Low] scsi: qla2xxx: Fixes trailer references unknown commit SHA
  3867c4e39203
--

commit 42d3ad27479cf22dc5c372a2f2623ad64e897764
Author: Nilesh Javali <njavali@marvell.com>

> scsi: qla2xxx: Free fabric scan SRB if defer unmap fails
>
> qla2x00_defer_sp_unmap() can still fail when the unmap work event
> cannot be allocated in hard IRQ. Mirror qla2x00_async_sns_sp_done()
> and drop CT DMA plus the SRB kref in that fallback. dma_free_coherent()
> is not IRQ-safe on all platforms; log when this last-resort path
> runs so a leak-avoiding free is not silent.
>
> Cc: stable@vger.kernel.org
> Fixes: 3867c4e39203 ("scsi: qla2xxx: Unmap scan SRBs when alloc_work refu=
ses")
> Reported-by: Sashiko <sashiko-dev@google.com>
> Signed-off-by: Nilesh Javali <njavali@marvell.com>

[Severity: Low]
Does the Fixes tag point to an unresolvable commit?  The cited commit is not
in repository history, and commit "scsi: qla2xxx: Unmap scan SRBs when
alloc_work refuses" is an earlier unmerged patch in this series.  Should th=
is
change be folded into that patch or have the Fixes tag dropped?

> diff --git a/drivers/scsi/qla2xxx/qla_gs.c b/drivers/scsi/qla2xxx/qla_gs.c
> index 4616d84d849d7..e9f3aeb9a23e3 100644
> --- a/drivers/scsi/qla2xxx/qla_gs.c
> +++ b/drivers/scsi/qla2xxx/qla_gs.c
> @@ -535,6 +535,37 @@ qla2x00_gnn_id(scsi_qla_host_t *vha, sw_info_t *list)
>  	return (rval);
>  }
> =20
> +/* IRQ context: last resort when defer/alloc_work cannot run */
> +static void qla2x00_irq_free_ct_sp(scsi_qla_host_t *vha, srb_t *sp)
> +{
> +	/*
> +	 * Last resort from scan/SNS completion IRQ after
> +	 * qla2x00_defer_sp_unmap() could not queue process-context
> +	 * unmap. dma_free_coherent() is not IRQ-safe on all
> +	 * platforms; prefer the unmap workqueue.
> +	 */
> +	ql_log(ql_log_warn, vha, 0xffff,
> +	       "%s: IRQ CT DMA free for %s\n", __func__, sp->name);
> +	if (sp->u.iocb_cmd.u.ctarg.req) {
> +		dma_free_coherent(&vha->hw->pdev->dev,
> +		    sp->u.iocb_cmd.u.ctarg.req_allocated_size,
> +		    sp->u.iocb_cmd.u.ctarg.req,
> +		    sp->u.iocb_cmd.u.ctarg.req_dma);
> +		sp->u.iocb_cmd.u.ctarg.req =3D NULL;
> +	}
> +
> +	if (sp->u.iocb_cmd.u.ctarg.rsp) {
> +		dma_free_coherent(&vha->hw->pdev->dev,
> +		    sp->u.iocb_cmd.u.ctarg.rsp_allocated_size,
> +		    sp->u.iocb_cmd.u.ctarg.rsp,
> +		    sp->u.iocb_cmd.u.ctarg.rsp_dma);
> +		sp->u.iocb_cmd.u.ctarg.rsp =3D NULL;
> +	}
> +
> +	/* ref: INIT */
> +	kref_put(&sp->cmd_kref, qla2x00_sp_release);
> +}

[Severity: High]
Can calling dma_free_coherent() from qla2x00_irq_free_ct_sp() crash the
kernel in interrupt context?

Both fallback paths in qla_async_scan_sp_done() run in hard IRQ context with
ha->hardware_lock held and invoke this helper when qla2x00_defer_sp_unmap()
fails its GFP_ATOMIC allocation under memory pressure.

dma_free_coherent() hits WARN_ON(irqs_disabled()) in dma_free_attrs().  On
IOMMU-enabled systems where qla_fab_async_scan()'s GFP_KERNEL allocations a=
re
vmalloc-remapped, freeing them reaches vunmap() and hits
BUG_ON(in_interrupt()) and might_sleep() while holding ha->hardware_lock.

This regresses the IRQ-safety fix from 8eca023592e8 ("scsi: qla2xxx: Fix sc=
an
state machine race and IRQ-unsafe sp_unmap").  Could qla2x00_defer_sp_unmap=
()
avoid dynamic GFP_ATOMIC allocation (for example, by linking sp onto a
deferred-unmap list drained by a static work_struct) so process-context unm=
ap
cannot fail?

[ ... ]

> @@ -3551,9 +3564,7 @@ static void qla_async_scan_sp_done(srb_t *sp, int r=
es)
>  			 * workqueue that still runs during teardown.
>  			 */
>  			if (qla2x00_defer_sp_unmap(vha, sp))
> -				ql_log(ql_log_warn, vha, 0x2029,
> -				       "%s: Failed to schedule sp_unmap, sp leaked\n",
> -				       name);
> +				qla2x00_irq_free_ct_sp(vha, sp);
> =20
>  			spin_lock_irqsave(&vha->work_lock, flags);
>  			vha->scan.scan_flags &=3D ~SF_SCANNING;

[Severity: Medium]
Can releasing sp here cause a use-after-free of vha on the following
vha->work_lock and vha->scan accesses?

During NPIV vport deletion, sp holds the last vha->vref_count reference.
When qla2x00_irq_free_ct_sp() calls kref_put() -> qla2x00_sp_release() ->
qla2x00_rel_sp() -> QLA_VHA_MARK_NOT_BUSY(vha), vref_count drops to zero and
unblocks qla24xx_vport_delete():

CPU0                               CPU1 (<hardirq>)
qla24xx_vport_delete()
  vha->flags.delete_progress =3D 1
  scsi_remove_host(vha->host)
  qla24xx_deallocate_vp_id(vha)
    /* waits for vref_count =3D=3D 0 */
                                   qla_async_scan_sp_done()
                                     qla2x00_post_next_scan_work()
                                     qla2x00_defer_sp_unmap()
                                     qla2x00_irq_free_ct_sp(vha, sp)
                                       ...
                                       QLA_VHA_MARK_NOT_BUSY(vha)
  qla2x00_flush_deferred_sp_unmap()
  scsi_host_put(vha->host)
    /* frees vha */
                                     spin_lock_irqsave(&vha->work_lock,
                                                       flags)
                                       <-- use-after-free

The same ordering occurs in the res =3D=3D 0 fallback path of
qla_async_scan_sp_done().  Updating vha->scan and vha->dpc_flags before
calling qla2x00_defer_sp_unmap() or qla2x00_irq_free_ct_sp() would keep vha
pinned until those accesses finish.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210151606.8434=
45-1-njavali@marvell.com?part=3D10
