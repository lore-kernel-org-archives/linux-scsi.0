Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917222;
	b=0WR5IT4SSN/yI7IgiIDWWsp2Xbi6aW0rkYO6q6zAvK9l4wOhANvQ/YGJg5cKnva088E8
	 4BPEmJ1bv8GnWp0sdK2jLEgfHclAw+1CfE8vxu7FzRZxsJD6qcd/j68jGMp1odppzfz56
	 m/W2Jv9IIdqPuixJF0u7uYgmziVcBobFOlWxu3M9Aw8gLBEVqsF6Rd7ULyvUPU8gYYThx
	 ALy+yf7GuMyWeeN7fnikT9Y78UvVfbffCWP5BBtO094lc2iEOQUFsFWKs88i4UR4WsHcn
	 9taqD7gLL+yQw0xA3zww+tBm/dqPgGhaFyLVD9T3uQrS4+TocBJaBcyXNaoPBeFGvfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917222;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=5bYUOFSqmGxHD3328cTtOOKD/szQ+RjStYdLlsmaATo=;
	b=sU+OroANdjMsYxbx5OtnnLTibOl4iWujMUCnqf4i9ILgpkET+vWghdWhTUwJjS96S5Pj
	 zww3C7rYmKQ+xsL6Y32O9Yf0pQSwuevBLMT9xk7iUJXc8xQ56fqJK8AVYiqUf0i1K+dGZ
	 qEuxZzkC8cQ2Luqghpkbp5Sjo5JW8LgcPppmYzHy2OwUHQnbl1blxrwBFsP0nO0vjbsLI
	 MSKa8TZmPm1R5w/kOQv6O+EiQp8iRNrgOTEEqAzmsjTBpXT5rxU/tcWbD0Bkq1GOfWmY9
	 vx66RYUNigpjzlaYlxRFlgKMGf0fLS1HMpc3Io91qD2ryeUMDcjEYwPeocBrU7kac8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NBn+Efxj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63C6E606A690
	for <linux-scsi@vger.kernel.org>; Thu, 10 Dec 2026 15:40:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NBn+Efxj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2E0501F00936;
	Thu, 10 Dec 2026 15:40:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796917222;
	bh=5bYUOFSqmGxHD3328cTtOOKD/szQ+RjStYdLlsmaATo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=NBn+Efxjx87ONrHzf5v4to41+TMVMftMxJt2s26OlcGTLyNjEQIJ2IKqcr0FUFj/4
	 5I/hUfx1fKVa7tSl2QafnrVrr2O4UZiupOe+7fAIngBjr114I9ZsuJQTXlBSSBNANT
	 /CVDZRzpX5x2B2rSai0gRdLhhRdJmEb1B+4p4khkmfqbhJJECF6NQ0hYtYOV7h7Ilq
	 Lm68gTqDLtTePRnBlmzphgoE5VbvDeLDyKuN5tgKLLeWAt/xuYpnuFfLdFo7NnwTiY
	 XVgLN2uaeIGfdtGqH2Nsprc9ScAjSrdSGyNOjv7rq0A6GdmF7EC3+GLnrBewlggipr
	 O16scaKeL1hcA==
Message-ID: <sashiko-outbox-261484@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 05/12] scsi: qla2xxx: Unmap scan SRBs when alloc_work
 refuses
Reply-To: sashiko-reviews@lists.linux.dev
To: "Nilesh Javali" <njavali@marvell.com>
Cc: linux-scsi@vger.kernel.org
In-Reply-To: <20261210151606.843445-6-njavali@marvell.com>
References: <20261210151606.843445-1-njavali@marvell.com>
 <20261210151606.843445-6-njavali@marvell.com>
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
Date: Thu, 10 Dec 2026 15:40:21 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [High] scsi: qla2xxx: vport scan SRBs bypass defer unmap and hang HBA
  unload
- [Medium] scsi: qla2xxx: UAF of vha after qla2x00_defer_sp_unmap() in
  scan done
- [Medium] scsi: qla2xxx: premature deferred sp unmap flush in
  qla2x00_free_device()
- [Medium] scsi: qla2xxx: fallible GFP_ATOMIC alloc in
  qla2x00_defer_sp_unmap()
- [Low] scsi: qla2xxx: Fixes trailer cites nonexistent SHA 30969c4b95bf
--

commit a809fbb7fabdbf7c35ef64a3228c0f2e88733231
Author: Nilesh Javali <njavali@marvell.com>

> scsi: qla2xxx: Unmap scan SRBs when alloc_work refuses
>
> qla2x00_post_next_scan_work() fails only when qla2x00_alloc_work()
> returns NULL. Retrying that allocator for QLA_EVT_UNMAP hits the same
> UNLOADING or delete_progress check, so the scan SRB, its CT DMA, the
> qpair refcount, and vha->vref_count are never released.
>
> Queue qla24xx_sp_unmap() on a workqueue that is not gated by those
> flags and is not dropped by qla2x00_iocb_work_fn(). Hold vref and
> scsi_host_get() while that work is queued so NPIV vport delete cannot
> free the vha first. Flush the workqueue from qla24xx_vport_delete()
> and from physical-HBA teardown.
>
> Cc: stable@vger.kernel.org
> Fixes: 30969c4b95bf ("scsi: qla2xxx: Fix scan state machine race and IRQ-=
unsafe sp_unmap")
> Reported-by: Sashiko <sashiko-dev@google.com>
> Signed-off-by: Nilesh Javali <njavali@marvell.com>

[Severity: Low]
The Fixes tag references a commit that is not in the repository.  Should
it cite:

  Fixes: 8eca023592e8 ("scsi: qla2xxx: Fix scan state machine race and IRQ-=
unsafe sp_unmap")

[ ... ]

> diff --git a/drivers/scsi/qla2xxx/qla_gs.c b/drivers/scsi/qla2xxx/qla_gs.c
> index efe98609c149d..160786e4d404b 100644
> --- a/drivers/scsi/qla2xxx/qla_gs.c
> +++ b/drivers/scsi/qla2xxx/qla_gs.c

[ ... ]

> @@ -3546,16 +3545,15 @@ static void qla_async_scan_sp_done(srb_t *sp, int=
 res)
>  		 */
>  		rc =3D qla2x00_post_next_scan_work(vha, sp, QLA_EVT_SCAN_FINISH);
>  		if (rc) {
> -			/* Defer sp_unmap to process context -- we are in IRQ */
> -			e =3D qla2x00_alloc_work(vha, QLA_EVT_UNMAP);
> -			if (e) {
> -				e->u.iosb.sp =3D sp;
> -				qla2x00_post_work(vha, e);
> -			} else {
> +			/*
> +			 * alloc_work() just failed for the same UNLOADING
> +			 * or delete_progress check. Queue unmap on a
> +			 * workqueue that still runs during teardown.
> +			 */
> +			if (qla2x00_defer_sp_unmap(vha, sp))
>  				ql_log(ql_log_warn, vha, 0x2029,
>  				       "%s: Failed to schedule sp_unmap, sp leaked\n",
>  				       name);
> -			}
> =20
>  			spin_lock_irqsave(&vha->work_lock, flags);
>  			vha->scan.scan_flags &=3D ~SF_SCANNING;

[Severity: Medium]
Can this access a freed vha after qla2x00_defer_sp_unmap() returns?

During NPIV vport deletion after scsi_remove_host(), scsi_host_get() in
qla2x00_defer_sp_unmap() returns NULL and this CPU holds no remaining pin
on vha once the work item is queued:

CPU0 (qla_async_scan_sp_done)     CPU1 (vport_delete / kworker)
qla2x00_defer_sp_unmap(vha, sp)
  queue_work(qla_sp_unmap_wq, ...)
                                  qla_sp_unmap_work()
                                    qla24xx_sp_unmap(vha, sp)
                                    QLA_VHA_MARK_NOT_BUSY(vha)
                                  qla24xx_vport_delete()
                                    qla24xx_deallocate_vp_id(vha)
                                    qla2x00_flush_deferred_sp_unmap()
                                    scsi_host_put(vha->host)
spin_lock_irqsave(&vha->work_lock, ...)  <-- use-after-free

CPU0 then writes to freed vha->scan and vha->dpc_flags and dereferences
freed vha->hw in qla2xxx_wake_dpc().  The same happens on the
success-fallback path below when setting vha->dpc_flags.

Updating vha state before calling qla2x00_defer_sp_unmap() would avoid
touching vha after handing off the last reference.

[ ... ]

> diff --git a/drivers/scsi/qla2xxx/qla_os.c b/drivers/scsi/qla2xxx/qla_os.c
> index 5681c1b7b4814..3e08317faf8a5 100644
> --- a/drivers/scsi/qla2xxx/qla_os.c
> +++ b/drivers/scsi/qla2xxx/qla_os.c
> @@ -4181,6 +4181,11 @@ qla2x00_free_device(scsi_qla_host_t *vha)
>  	struct qla_hw_data *ha =3D vha->hw;
> =20
>  	qla2x00_abort_all_cmds(vha, DID_NO_CONNECT << 16);
> +	/*
> +	 * Scan completions during unload queue SRB unmap here. Drain
> +	 * it before the vha and its DMA are freed.
> +	 */
> +	qla2x00_flush_deferred_sp_unmap();
> =20
>  	/* Disable timer */
>  	if (vha->timer_active)

[Severity: Medium]
Can late scan completions still queue work onto qla_sp_unmap_wq after
this flush returns?

qla2x00_free_device() flushes here before disabling interrupts, freeing
IRQs (qla2x00_free_irqs()), and destroying ha->wq.  In addition,
qla2x00_async_iocb_timeout() clears outstanding_cmds[h] and drops
qp_lock_ptr before calling sp->done(), so qla2x00_abort_all_cmds() skips
the SRB:

CPU0 (qla2x00_remove_one)         CPU1 (qla2x00_async_iocb_timeout)
                                  outstanding_cmds[h] =3D NULL
                                  spin_unlock_irqrestore(qp_lock_ptr)
qla2x00_free_device()
  qla2x00_abort_all_cmds()
  qla2x00_flush_deferred_sp_unmap()
                                  sp->done() -> qla_async_scan_sp_done()
                                    qla2x00_defer_sp_unmap(vha, sp)
  qla2x00_mem_free(ha)
  qla2x00_free_queues(ha)
scsi_host_put(base_vha->host)
kfree(ha)
                                  qla_sp_unmap_work()
                                    qla24xx_sp_unmap() <-- use-after-free

Because scsi_remove_host() has already run, scsi_host_get() fails and
qla2x00_remove_one() does not wait on base_vha->vref_count.  When
qla_sp_unmap_work() runs, it dereferences freed base_vha, ha,
ha->base_qpair, and the destroyed ha->srb_mempool.

Flushing after disable_intrs(), qla2x00_free_irqs(), and
destroy_workqueue(ha->wq) (just before qla2x00_mem_free()) and
synchronizing with in-flight SRB timeout callbacks would close this
window.

[ ... ]

> @@ -5353,6 +5358,66 @@ struct scsi_qla_host *qla2x00_create_host(const st=
ruct scsi_host_template *sht,
>  	return vha;
>  }
> =20
> +/*
> + * Scan SRB unmap must run in process context, including after UNLOADING
> + * or delete_progress is set. qla2x00_alloc_work() refuses those states,
> + * and qla2x00_iocb_work_fn() returns without draining work_list.
> + */

[Severity: High]
Does qla2x00_alloc_work() actually refuse UNLOADING for NPIV vports?

qla2x00_remove_one() sets UNLOADING only on base_vha->dpc_flags and then
calls qla2x00_abort_isp_cleanup() -> qla2x00_abort_all_cmds() before
qla2x00_delete_all_vps() sets vp->flags.delete_progress.  For an
in-flight vport scan SRB, qla2x00_alloc_work() checks UNLOADING on
vp->dpc_flags (false), so it succeeds and posts QLA_EVT_SCAN_FINISH to
vp->work_list instead of falling back to qla2x00_defer_sp_unmap().

qla2x00_iocb_work_fn() then checks base_vha->dpc_flags (true) and returns
without draining vp->work_list, permanently stranding the SRB and work
event along with their vp->vref_count references.  When
qla2x00_remove_one() reaches qla2x00_delete_all_vps() ->
qla24xx_deallocate_vp_id(), wait_event(vha->vref_waitq,
atomic_read(&vha->vref_count) =3D=3D 0) (added in commit "scsi: qla2xxx:
Wait out vref_count after deallocate timeout") hangs forever.

Checking UNLOADING on base_vha->dpc_flags in qla2x00_alloc_work() would
align it with qla2x00_iocb_work_fn().

[ ... ]

> +int qla2x00_defer_sp_unmap(struct scsi_qla_host *vha, srb_t *sp)
> +{
> +	struct qla_sp_unmap_evt *ue;
> +
> +	if (!qla_sp_unmap_wq)
> +		return QLA_FUNCTION_FAILED;
> +
> +	ue =3D kzalloc_obj(struct qla_sp_unmap_evt, GFP_ATOMIC);
> +	if (!ue)
> +		return QLA_FUNCTION_FAILED;

[Severity: Medium]
Can this GFP_ATOMIC allocation fail under memory pressure and leak the
scan SRB?

qla_sp_unmap_wq is created with WQ_MEM_RECLAIM, and
qla2x00_defer_sp_unmap() is itself reached when qla2x00_alloc_work()
fails its GFP_ATOMIC allocation under OOM.  If kzalloc_obj() fails here,
qla_async_scan_sp_done() permanently leaks sp, its coherent CT DMA
buffers, base_qpair->ref_count, and vha->vref_count, which hangs
qla24xx_deallocate_vp_id() forever during NPIV vport deletion.

Note that the later commit "scsi: qla2xxx: Free fabric scan SRB if defer
unmap fails" keeps this allocation fallible and instead falls back to
calling dma_free_coherent() from IRQ context, which triggers
WARN_ON(irqs_disabled()) in dma_free_attrs() and risks vunmap() in atomic
context.

Embedding struct work_struct (and host_got) in srb_t or struct ct_arg
would make qla2x00_defer_sp_unmap() allocation-free and infallible.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210151606.8434=
45-1-njavali@marvell.com?part=3D5
