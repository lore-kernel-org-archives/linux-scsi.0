Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797242444;
	b=yF2OzZEYaf8XiF/QWhhkKfm74cjBDH4adglIL2RmcBUDtPparDJ+KJif68apNUthmrwe
	 N6AEhBVIvWXcoedB6pknnN4/x4/JuVldOCpqqGdIxiCOtXUYiZ9HUmH1Un1WvetpcKj1V
	 PZxBXcgLpbldfl4tOurEkpX/un5MktC4Zqdn1JJxNv/zQqZtPGFyPoxZKx2I2XaI9Ofo3
	 Pdi9gsrHAcm+jvnU1wUgzfmWmkSvBV41UAUNiaPqP801Tnjurk6mrp47mwzsZ7HuAA1f0
	 pEZaYg6oxZ7ot81b/BLCmWmxzhHJwKWZbUBwl+/jv0PDp5P4SEH1AKuGzqTsqtt03hA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797242444;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=XK8xF4amptDwmm3bUlJ6rpYWSwB1uT6XWZkqNVERnAI=;
	b=x/Mti0IIlZGigZLba5UL9hAfB1i1aLMqjuTQO4nDfulmRUpJ53cvvfdeCDCTHPnluUHl
	 aNMlRtdbBDSpBQNxDzdXTNL6DzlUjKWFYeth4SV9PyMKrC+gYZuu9xQnTKpRiNb9jbce7
	 FuL9baKAMvz5yWgNH5x/hYQcfmYysBAEepGfGBtUPKwA52h4MeY/vp5MtFCSiMShDNTQ5
	 Vu0LFZm8mWQaNknwiuKIjQlISNrmXLQRxbcEgmQMpKyU7WZ6Mb8zdhUqb8KMZ9lh5006H
	 DtN08IM8uDSpeiLdhdsS8gfNBxS0Sr3JtfQ59RzhD+LKxI/hxehdXbl1rrsNT1sj2aw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FbodXyan;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7403F606A330;
	Mon, 14 Dec 2026 10:00:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FbodXyan
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C29881F01566;
	Mon, 14 Dec 2026 10:00:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797242444;
	bh=XK8xF4amptDwmm3bUlJ6rpYWSwB1uT6XWZkqNVERnAI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=FbodXyanmS6q0vfoXzHrhbM5r8fFxlDPYwoo3uT0YLpKHBley8fZ6SMy00QTxSTAb
	 Bd738w3ZVgtgGNPPqxAy+YaHIOFM+PQow+d3EkW+IBXXQuRc005HV7GeThdoKa2cVZ
	 YIwEKCRjA9DcbXG5/tT/iHMR0Y5tDv/CiDQKJv4kZeda0y2ZWOj/h8OACd+MZTLb8N
	 fF9eJqeDPTZRGezM8anH1vr4xsL0y0/uw5cmwfsKjebbNerxw4g0CBFdni+GKNsRlP
	 iZhU2hiQG9Mne1wY0SXCAavlSoQJO4XU+BfVs6DjoLVP1C4mx3UFMnMnTyFFLSnh9k
	 IUsMzw6wjb8Hw==
Message-ID: <sashiko-outbox-268250@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v17 2/2] zfcp: Use DMA streaming API to map I/O
Reply-To: sashiko-reviews@lists.linux.dev
To: "M Nikhil" <nikh1092@linux.ibm.com>, linux-s390@vger.kernel.org, linux-scsi@vger.kernel.org
Cc: "Heiko Carstens" <hca@linux.ibm.com>, "Vasily Gorbik" <gor@linux.ibm.com>, "Alexander
 Gordeev" <agordeev@linux.ibm.com>, "Christian Borntraeger" <borntraeger@linux.ibm.com>
In-Reply-To: <20261214093648.144602-3-nikh1092@linux.ibm.com>
References: <20261214093648.144602-1-nikh1092@linux.ibm.com>
 <20261214093648.144602-3-nikh1092@linux.ibm.com>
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
Date: Mon, 14 Dec 2026 10:00:43 +0000

Thank you for your contribution! Sashiko AI review found 15 potential
issues to consider:
- [High] s390/zfcp: double DMA unmap and UAF on zfcp_fsf_req_send()
  failure race
- [High] scsi: zfcp: UAF and DMA leak in
  zfcp_scsi_eh_host_reset_handler()
- [High] scsi: zfcp: inverted drain order races in
  zfcp_scsi_eh_abort_handler()
- [High] scsi: zfcp: zfcp_scsi_task_mgmt_function() races with ERP
  request dismissal
- [High] zfcp: task management returns before zfcp_fsf_req_dismiss_all()
  finishes
- [High] zfcp: abort handler drains before zfcp_scsi_abort_unmap()
  leaving UAF
- [Medium] s390/zfcp: zfcp_adapter_enqueue() calls kthread_stop(NULL) on
  DMA mask error
- [Medium] s390/zfcp: CPU writes to DMA-mapped req->qtcb without sync
  for CPU
- [Medium] scsi: zfcp: undisclosed escalation of per-port FAST_IO_FAIL
  to host reset
- [Medium] scsi: zfcp: DMA mapping and double QTCB bounce under IRQ-off
  req_q_lock
- [Medium] scsi: zfcp: SCSI DMA unmap runs under IRQ-disabled abort_lock
- [Medium] zfcp: zfcp_scsi_forget_cmnds() unmaps DMA under abort_lock
  and req_list->lock
- [Low] s390/zfcp: malformed kernel-doc continuation lines for
  @scsi_teardown
- [Low] s390/zfcp: commit message contradicts QTCB mapping and DMA sync
  code
- [Low] scsi: zfcp: redundant O(N) sg_nents() walk on every DMA map and
  unmap
--

commit 7b797d482206302d17f093848392ba17c39537f7
Author: M Nikhil <nikh1092@linux.ibm.com>

zfcp: Use DMA streaming API to map I/O

This commit converts the zfcp driver to map QTCB, SRB, CT/ELS, and SCSI I/O
buffers through the DMA streaming API using sg_table.  It also adds hardware
stop tracking and SCSI command teardown flags so DMA mappings are released
before returning commands to SCSI error handling.

> Map buffers after updating their contents. For SCSI I/O, synchronize
> req->qtcb for device access in zfcp_fsf_fcp_cmnd() before submitting the
> request to QDIO. DMA unmapping handles synchronization for CPU access on
> the receive path.

[Severity: Low]
Does this paragraph match the code?  req->qtcb is mapped in
zfcp_fsf_req_create() before callers populate it, and
dma_sync_sgtable_for_device() is called in zfcp_fsf_req_send() for all
non-SRB requests rather than in zfcp_fsf_fcp_cmnd().

> diff --git a/drivers/s390/scsi/zfcp_aux.c b/drivers/s390/scsi/zfcp_aux.c
> index fea573e00f9df..eb1f34133df42 100644
> --- a/drivers/s390/scsi/zfcp_aux.c
> +++ b/drivers/s390/scsi/zfcp_aux.c

[ ... ]

> @@ -404,6 +416,9 @@ struct zfcp_adapter *zfcp_adapter_enqueue(struct ccw_=
device *ccw_device)
>  	rwlock_init(&adapter->erp_lock);
>  	rwlock_init(&adapter->abort_lock);
> =20
> +	if (zfcp_set_dma_mask_for_adapter(adapter))
> +		goto failed;
> +
>  	if (zfcp_erp_thread_setup(adapter))
>  		goto failed;

[Severity: Medium]
Can this error path trigger a NULL pointer dereference in
zfcp_erp_thread_kill()?

When zfcp_set_dma_mask_for_adapter() fails, adapter->erp_thread is still
NULL, but the failed label calls zfcp_erp_thread_kill(adapter) ->
kthread_stop(adapter->erp_thread) without checking for NULL, dereferencing
the NULL task_struct in kthread_stop().  Guarding kthread_stop() with an
if (adapter->erp_thread) check in zfcp_erp_thread_kill() prevents this
crash.

> diff --git a/drivers/s390/scsi/zfcp_def.h b/drivers/s390/scsi/zfcp_def.h
> index 6c761299a22f4..311062af13465 100644
> --- a/drivers/s390/scsi/zfcp_def.h
> +++ b/drivers/s390/scsi/zfcp_def.h

[ ... ]

> @@ -315,6 +335,9 @@ static inline u64 zfcp_scsi_dev_lun(struct scsi_devic=
e *sdev)
>   * @qdio_req: qdio queue related values
>   * @completion: used to signal the completion of the request
>   * @status: status of the request
> + * @scsi_teardown: teardown state of a SCSI command, see
> +		   %ZFCP_SCSI_TEARDOWN_EH_OWNED; protected by
> +		   &zfcp_adapter.abort_lock
>   * @qtcb: associated QTCB

[Severity: Low]
The continuation lines for @scsi_teardown omit the leading " * " prefix,
which causes scripts/kernel-doc to emit "bad line" warnings and drop those
lines from the generated documentation.

> diff --git a/drivers/s390/scsi/zfcp_fsf.c b/drivers/s390/scsi/zfcp_fsf.c
> index 12b3d2d0a2c87..47cdd0eab207b 100644
> --- a/drivers/s390/scsi/zfcp_fsf.c
> +++ b/drivers/s390/scsi/zfcp_fsf.c

[ ... ]

> @@ -84,6 +85,93 @@ static void zfcp_fsf_class_not_supp(struct zfcp_fsf_re=
q *req)
>  	req->status |=3D ZFCP_STATUS_FSFREQ_ERROR;
>  }
> =20
> +int zfcp_fsf_req_map_sg(struct zfcp_fsf_req *req, struct sg_table *sgt,
> +			enum dma_data_direction dma_dir)
> +{

[ ... ]

> +	saved_orig_nents =3D sgt->orig_nents;
> +	populated =3D sg_nents(sgt->sgl);
> +	if (populated > 0 && populated < sgt->orig_nents)
> +		sgt->orig_nents =3D populated;
> +
> +	ret =3D dma_map_sgtable(&req->adapter->ccw_device->dev, sgt, dma_dir, 0=
);
> +
> +	sgt->orig_nents =3D saved_orig_nents;
> +
> +	return ret;
> +}

[ ... ]

> +void zfcp_fsf_req_unmap_sg(struct device *dev, struct sg_table *sgt,
> +			   enum dma_data_direction dma_dir)
> +{

[ ... ]

> +	saved_orig_nents =3D sgt->orig_nents;
> +	populated =3D sg_nents(sgt->sgl);
> +	if (populated > 0 && populated < sgt->orig_nents)
> +		sgt->orig_nents =3D populated;
> +
> +	dma_unmap_sgtable(dev, sgt, dma_dir, 0);
> +
> +	sgt->orig_nents =3D saved_orig_nents;
> +}

[Severity: Low]
Is the full sg_nents() walk needed on every DMA map and unmap?

For SCSI commands, scsi_alloc_sgtables() already records the populated
entry count in scsi_sg_count() and scsi_prot_sg_count(), and metadata and
CT/ELS tables already have an exact orig_nents.  Walking the chained
scatterlist on both map and unmap adds two O(N) traversals inside
IRQ-disabled locks on every I/O; using dma_map_sg() and dma_unmap_sg() with
scsi_sg_count() (as scsi_dma_map() does) avoids the extra walks.

[ ... ]

> @@ -870,10 +961,27 @@ static struct zfcp_fsf_req *zfcp_fsf_req_create(str=
uct zfcp_qdio *qdio,
>  		req->qtcb->prefix.qtcb_version =3D FSF_QTCB_CURRENT_VERSION;
>  		req->qtcb->header.req_handle =3D req->req_id;
>  		req->qtcb->header.fsf_command =3D fsf_cmd;
> -	}
> =20
> -	zfcp_qdio_req_init(adapter->qdio, &req->qdio_req, req->req_id, sbtype,
> -			   req->qtcb, sizeof(struct fsf_qtcb));
> +		sg_init_one(&req->metadata_sg, req->qtcb,
> +			    sizeof(struct fsf_qtcb));
> +		req->metadata_sgt.sgl =3D &req->metadata_sg;
> +		req->metadata_sgt.orig_nents =3D 1;
> +
> +		if (zfcp_fsf_req_map_sg(req, &req->metadata_sgt,
> +					DMA_BIDIRECTIONAL)) {
> +			zfcp_fsf_req_free(req);
> +			return ERR_PTR(-EIO);
> +		}
> +
> +		zfcp_qdio_req_init(adapter->qdio, &req->qdio_req, req->req_id,
> +				   sbtype, true,
> +				   sg_dma_len(req->metadata_sgt.sgl),
> +				   sg_dma_address(req->metadata_sgt.sgl));
> +	} else {
> +		/* SRB */
> +		zfcp_qdio_req_init(adapter->qdio, &req->qdio_req, req->req_id,
> +				   sbtype, false, 0, 0);
> +	}
> =20
>  	return req;
>  }
> @@ -885,6 +993,15 @@ static int zfcp_fsf_req_send(struct zfcp_fsf_req *re=
q)
>  	struct zfcp_qdio *qdio =3D adapter->qdio;
>  	u64 req_id =3D req->req_id;
> =20
> +	/*
> +	 * Flush all CPU-side QTCB writes to the SWIOTLB bounce buffer now
> +	 * that the QTCB is fully populated.  SRBs carry no outbound QTCB.
> +	 */
> +	if (!is_srb)
> +		dma_sync_sgtable_for_device(&adapter->ccw_device->dev,
> +					    &req->metadata_sgt,
> +					    DMA_BIDIRECTIONAL);

[Severity: Medium]
Does mapping req->qtcb in zfcp_fsf_req_create() violate the streaming DMA
buffer ownership contract?

Once dma_map_sgtable() succeeds, req->qtcb belongs to the DMA domain, yet
all non-SRB callers (such as zfcp_fsf_fcp_cmnd()) write directly to
req->qtcb->header and req->qtcb->bottom without calling
dma_sync_sgtable_for_cpu().  Under SWIOTLB this also bounce-copies
sizeof(struct fsf_qtcb) twice per request: once incomplete in
zfcp_fsf_req_create() and again in zfcp_fsf_req_send().  Deferring the QTCB
DMA mapping and SBALE 1 population until zfcp_fsf_req_send() avoids both
the API violation and the redundant bounce copy.

[ ... ]

> @@ -2469,11 +2683,23 @@ static void zfcp_fsf_fcp_cmnd_handler(struct zfcp=
_fsf_req *req)
>  	read_lock_irqsave(&req->adapter->abort_lock, flags);
> =20
>  	scpnt =3D req->data;
> -	if (unlikely(!scpnt)) {
> +	if (unlikely(req->scsi_teardown &
> +		     (ZFCP_SCSI_TEARDOWN_EH_OWNED |
> +		     ZFCP_SCSI_TEARDOWN_UNMAPPED))) {
> +		/*
> +		 * scsi_eh owns the command, so never touch it beyond the
> +		 * unmap.  The request is off the request list, so the
> +		 * hardware is done with the buffers and nobody else can
> +		 * unmap them anymore, unless they are already unmapped.
> +		 */
> +		if (!(req->scsi_teardown & ZFCP_SCSI_TEARDOWN_UNMAPPED))
> +			zfcp_scsi_unmap_cmnd(req->adapter, scpnt);
>  		read_unlock_irqrestore(&req->adapter->abort_lock, flags);
>  		return;
>  	}
> =20
> +	zfcp_scsi_unmap_cmnd(req->adapter, scpnt);

[Severity: Medium]
Will calling zfcp_scsi_unmap_cmnd() inside read_lock_irqsave() cause long
IRQ-off stalls on SCSI read completions?

Under Secure Execution (SWIOTLB), dma_unmap_sgtable() for DMA_FROM_DEVICE
copies up to 574 segments (~2.3 MB) back to guest pages and acquires
SWIOTLB area locks while local hardware interrupts are disabled.  Because
adapter->abort_lock is never acquired from hardirq context, using _bh
locking or moving the unmap outside the IRQ-disabled section avoids these
latency spikes.

[ ... ]

> @@ -2620,20 +2846,22 @@ int zfcp_fsf_fcp_cmnd(struct scsi_cmnd *scsi_cmnd)
> =20
>  	if ((scsi_get_prot_op(scsi_cmnd) !=3D SCSI_PROT_NORMAL) &&
>  	    scsi_prot_sg_count(scsi_cmnd)) {
> -		zfcp_qdio_set_data_div(qdio, &req->qdio_req,
> -				       scsi_prot_sg_count(scsi_cmnd));
> -		retval =3D zfcp_qdio_sbals_from_sg(qdio, &req->qdio_req,
> -						 scsi_prot_sglist(scsi_cmnd));
> +		retval =3D zfcp_qdio_sbals_from_sg(qdio,
> +						 &scsi_cmnd->prot_sdb->table,
> +						 req,
> +						 scsi_cmnd->sc_data_direction);
>  		if (retval)
>  			goto failed_scsi_cmnd;
> +		zfcp_qdio_set_data_div(qdio, &req->qdio_req,
> +				       scsi_cmnd->prot_sdb->table.nents);
>  		io->prot_data_length =3D zfcp_qdio_real_bytes(
>  						scsi_prot_sglist(scsi_cmnd));
>  	}
> =20
> -	retval =3D zfcp_qdio_sbals_from_sg(qdio, &req->qdio_req,
> -					 scsi_sglist(scsi_cmnd));
> +	retval =3D zfcp_qdio_sbals_from_sg(qdio, &scsi_cmnd->sdb.table, req,
> +					 scsi_cmnd->sc_data_direction);
>  	if (unlikely(retval))
> -		goto failed_scsi_cmnd;
> +		goto failed_normal_scsi_map;

[Severity: Medium]
Can mapping the SCSI data and protection SG tables inside
spin_lock_irqsave(&qdio->req_q_lock, flags) serialize all submissions on
the adapter for long IRQ-off intervals?

Under SWIOTLB, zfcp_qdio_sbals_from_sg() -> dma_map_sgtable() allocates
SWIOTLB slots and bounce-copies up to 574 segments (~2.3 MB) per command,
on top of the double QTCB bounce, while holding the single per-adapter
qdio->req_q_lock with IRQs disabled.  Because scsi_cmnd->sdb and prot_sdb
are privately owned by the submitting CPU before queuing, mapping them
before acquiring qdio->req_q_lock avoids this contention and IRQ-off
latency.

> @@ -2641,12 +2869,26 @@ int zfcp_fsf_fcp_cmnd(struct scsi_cmnd *scsi_cmnd)
> =20
>  	retval =3D zfcp_fsf_req_send(req);
>  	if (unlikely(retval))
> -		goto failed_scsi_cmnd;
> +		goto failed_req_send;
> +
>  	/* NOTE: DO NOT TOUCH req PAST THIS POINT! */
> =20
>  	goto out;
> =20
> +failed_req_send:
> +	zfcp_fsf_req_unmap_sg(&req->adapter->ccw_device->dev,
> +			      &scsi_cmnd->sdb.table,
> +			      scsi_cmnd->sc_data_direction);
> +failed_normal_scsi_map:
> +	if ((scsi_get_prot_op(scsi_cmnd) !=3D SCSI_PROT_NORMAL) &&
> +	    scsi_prot_sg_count(scsi_cmnd))
> +		zfcp_fsf_req_unmap_sg(&req->adapter->ccw_device->dev,
> +				      &scsi_cmnd->prot_sdb->table,
> +				      scsi_cmnd->sc_data_direction);
>  failed_scsi_cmnd:
> +	zfcp_qdio_zero_sbals(qdio->req_q, req->qdio_req.sbal_first,
> +			     req->qdio_req.sbal_number);
> +	zfcp_fsf_req_unmap_metadata(req);
>  	zfcp_fsf_req_free(req);
>  	scsi_cmnd->host_scribble =3D NULL;

[Severity: High]
Can failed_req_send double-unmap DMA buffers and use-after-free req when
zfcp_fsf_req_send() fails concurrently with ERP dismissal or a SCSI reset?

zfcp_fsf_req_send() adds req to adapter->req_list before calling
zfcp_qdio_send().  Because zfcp_fsf_fcp_cmnd() does not check
ZFCP_STATUS_ADAPTER_QDIOUP under req_q_lock and zfcp_qdio_close() leaves
req_q_free positive until after qdio_shutdown(), an adapter close can
dismiss and free req before zfcp_fsf_req_send() tries to remove it:

CPU0 (zfcp_fsf_fcp_cmnd)          CPU1 (ERP thread)
zfcp_fsf_req_send()
  zfcp_reqlist_add(..., req)
                                  zfcp_qdio_close()
                                  zfcp_fsf_req_dismiss_all()
                                    zfcp_reqlist_move(...)
                                    zfcp_fsf_req_complete(req)
                                      unmap metadata & scsi_cmnd
                                      scsi_done(scsi_cmnd)
                                      zfcp_fsf_req_free(req)
  zfcp_qdio_send() -> fails
  zfcp_reqlist_find_rm() -> NULL
  return -EIO
failed_req_send:
  zfcp_fsf_req_unmap_sg(...)      <-- double unmap / use-after-free
  zfcp_fsf_req_free(req)          <-- double free

Even when zfcp_reqlist_find_rm() finds req, a concurrent
zfcp_scsi_forget_cmnds() can unmap scsi_cmnd and set
ZFCP_SCSI_TEARDOWN_UNMAPPED while req is on req_list, and failed_req_send
unmaps scsi_cmnd a second time without taking abort_lock or checking
ZFCP_SCSI_TEARDOWN_UNMAPPED.  Under SWIOTLB, double-unmapping frees bounce
slots twice and can corrupt concurrent I/O.

> diff --git a/drivers/s390/scsi/zfcp_scsi.c b/drivers/s390/scsi/zfcp_scsi.c
> index ea4b968352f4d..dcf4742508b81 100644
> --- a/drivers/s390/scsi/zfcp_scsi.c
> +++ b/drivers/s390/scsi/zfcp_scsi.c
> @@ -163,6 +163,97 @@ static int zfcp_scsi_sdev_init(struct scsi_device *s=
dev)

[ ... ]

> +static void zfcp_scsi_abort_unmap(struct zfcp_adapter *adapter,
> +				  struct scsi_cmnd *scpnt, u64 old_reqid)
> +{
> +	struct zfcp_fsf_req *old_req;
> +	unsigned long flags;
> +
> +	write_lock_irqsave(&adapter->abort_lock, flags);
> +	old_req =3D zfcp_reqlist_find(adapter->req_list, old_reqid);
> +	if (old_req &&
> +	    !(old_req->scsi_teardown & ZFCP_SCSI_TEARDOWN_UNMAPPED)) {
> +		zfcp_scsi_unmap_cmnd(adapter, scpnt);
> +		old_req->scsi_teardown |=3D ZFCP_SCSI_TEARDOWN_UNMAPPED;
> +	}
> +	write_unlock_irqrestore(&adapter->abort_lock, flags);
> +}

[Severity: High]
Can zfcp_scsi_abort_unmap() miss old_req when an asynchronous ERP adapter
close starts after zfcp_erp_wait() returns in zfcp_scsi_eh_abort_handler()?

Because zfcp_erp_wait() runs before zfcp_scsi_abort_unmap(), an ERP close
starting in between can move old_req off adapter->req_list onto its local
remove_queue in zfcp_fsf_req_dismiss_all() before abort_unmap checks
req_list:

CPU0 (eh_abort_handler)           CPU1 (ERP thread)
zfcp_erp_wait(adapter)
zfcp_qdio_drain_completions(...)
                                  zfcp_fsf_req_dismiss_all()
                                    zfcp_reqlist_move(..., &remove_queue)
zfcp_scsi_abort_unmap()
  zfcp_reqlist_find() -> NULL
return SUCCESS
scsi_eh frees/reuses scpnt
                                    zfcp_fsf_fcp_cmnd_handler(old_req)
                                      zfcp_scsi_unmap_cmnd(..., scpnt)
                                        <-- use-after-free

Unmapping under SWIOTLB for a DMA_FROM_DEVICE read then bounces data into
freed or reallocated pages.  Waiting for ERP dismissal after
zfcp_scsi_abort_unmap() closes this window.

> @@ -179,12 +270,28 @@ static int zfcp_scsi_eh_abort_handler(struct scsi_c=
mnd *scpnt)
>  	write_lock_irqsave(&adapter->abort_lock, flags);
> =20
>  	old_req =3D zfcp_reqlist_find(adapter->req_list, old_reqid);
> -	if (!old_req) {
> +	if (!old_req ||
> +	    (old_req->scsi_teardown & (ZFCP_SCSI_TEARDOWN_EH_OWNED |
> +				       ZFCP_SCSI_TEARDOWN_UNMAPPED))) {
>  		write_unlock_irqrestore(&adapter->abort_lock, flags);
>  		zfcp_dbf_scsi_abort("abrt_or", scpnt, NULL);
>  		return FAILED; /* completion could be in progress */
>  	}
> -	old_req->data =3D NULL;
> +

[ ... ]

> +	old_req->scsi_teardown |=3D ZFCP_SCSI_TEARDOWN_EH_OWNED;

[Severity: High]
Does retaining old_req->data =3D scpnt here cause a use-after-free and DMA
mapping leak when a local link-down escalates to
zfcp_scsi_eh_host_reset_handler()?

On FSF_STATUS_READ_LINK_DOWN, zfcp_fsf_link_down_info_eval() sets
ZFCP_STATUS_COMMON_ERP_FAILED on adapter->status while leaving QDIO up and
in-flight requests on adapter->req_list.  When fast_io_fail_tmo fires,
abort and task management now return FAILED (channel still running) and
escalate to zfcp_scsi_eh_host_reset_handler():

drivers/s390/scsi/zfcp_scsi.c:zfcp_scsi_eh_host_reset_handler() {
	...
	zfcp_erp_adapter_reopen(adapter, 0, "schrh_1");
	zfcp_erp_wait(adapter);
	fc_ret =3D fc_block_scsi_eh(scpnt);
	if (fc_ret)
		ret =3D fc_ret;
	return ret;
}

Because clear is 0, zfcp_erp_handle_failed() suppresses the adapter reopen
when ZFCP_STATUS_COMMON_ERP_FAILED is set, so zfcp_qdio_close() and
zfcp_fsf_req_dismiss_all() never run.  Host reset returns FAST_IO_FAIL (or
SUCCESS), scsi_eh frees or reuses scpnt, and a later link-up dismissal or
late completion runs zfcp_fsf_fcp_cmnd_handler() -> zfcp_scsi_unmap_cmnd()
on the freed scpnt, causing a use-after-free and SWIOTLB overwrite of freed
pages.

> @@ -198,16 +305,39 @@ static int zfcp_scsi_eh_abort_handler(struct scsi_c=
mnd *scpnt)
>  		zfcp_erp_wait(adapter);
>  		ret =3D fc_block_scsi_eh(scpnt);
>  		if (ret) {
> +			/*
> +			 * fast_io_fail_tmo fired.  This may come from a
> +			 * per-port reopen that closes the port without
> +			 * shutting QDIO down or dismissing requests, so the
> +			 * hardware may still use the buffers.  Only unmap if
> +			 * the channel has provably stopped; otherwise
> +			 * escalate and leave the unmap to a later completion,
> +			 * dismissal or reset.
> +			 */
>  			zfcp_dbf_scsi_abort("abrt_bl", scpnt, NULL);
> -			return ret;
> +			if (!zfcp_scsi_channel_stopped(adapter))
> +				return FAILED;
> +			retval =3D ret; /* FAST_IO_FAIL, channel is stopped */
> +			goto out_unmap;
>  		}

[Severity: Medium]
Should the commit message disclose that per-port fast_io_fail_tmo now
escalates to a full-adapter host reset?

Previously, both zfcp_scsi_eh_abort_handler() and
zfcp_scsi_task_mgmt_function() returned FAST_IO_FAIL immediately so scsi_eh
fast-failed only the affected port's commands.  Returning FAILED whenever
the FCP channel is still running escalates a single remote-port outage to
zfcp_scsi_eh_host_reset_handler(), resetting the adapter and interrupting
I/O across all healthy sibling remote ports.

> @@ -219,41 +349,79 @@ static int zfcp_scsi_eh_abort_handler(struct scsi_c=
mnd *scpnt)

[ ... ]

> +out_unmap:

[ ... ]

> +	zfcp_erp_wait(adapter);
> +	zfcp_qdio_drain_completions(adapter->qdio);
> +	zfcp_scsi_abort_unmap(adapter, scpnt, old_reqid);
> +
>  	return retval;
>  }

[Severity: High]
Is the ordering between zfcp_qdio_drain_completions() and
zfcp_scsi_abort_unmap() inverted here?

zfcp_qdio_drain_completions() re-enables qdio->irq_tasklet before
zfcp_scsi_abort_unmap() inspects adapter->req_list.  A late completion can
pop old_req from req_list in that window and unmap scpnt after
zfcp_scsi_eh_abort_handler() has already returned scpnt to scsi_eh:

CPU0 (eh_abort_handler)           CPU1 (qdio->irq_tasklet)
zfcp_qdio_drain_completions()
  tasklet_enable(&irq_tasklet)
                                  zfcp_fsf_reqid_check()
                                    zfcp_reqlist_find_rm(..., old_reqid)
                                    zfcp_fsf_req_complete(old_req)
zfcp_scsi_abort_unmap()
  zfcp_reqlist_find() -> NULL
return SUCCESS
scsi_eh frees/requeues scpnt
                                      zfcp_fsf_fcp_cmnd_handler(old_req)
                                        zfcp_scsi_unmap_cmnd(..., scpnt)
                                          <-- use-after-free

If scsi_eh requeued scpnt, this also prematurely unmaps the active retry,
and if scsi_eh freed it, SWIOTLB bounces read data into freed memory.
Draining completions after zfcp_scsi_abort_unmap() ensures any completion
that already popped old_req has finished unmapping before returning.

[ ... ]

> -	zfcp_dbf_scsi_nullcmnd((struct scsi_cmnd *)old_req->data, old_req);
> -	old_req->data =3D NULL;
> +	zfcp_dbf_scsi_nullcmnd(scpnt, old_req);
> +	zfcp_scsi_unmap_cmnd(old_req->adapter, scpnt);
> +	old_req->scsi_teardown |=3D ZFCP_SCSI_TEARDOWN_UNMAPPED;
>  }

[Severity: Medium]
Can calling zfcp_scsi_unmap_cmnd() inside zfcp_scsi_forget_cmnd() stall
unrelated healthy devices on the adapter during a LUN or target reset?

zfcp_scsi_forget_cmnds() holds write_lock_irqsave(&adapter->abort_lock) and
zfcp_reqlist_apply_for_all() holds spin_lock_irqsave(&rl->lock) across all
128 buckets for the entire callback loop.  With can_queue =3D 4096 and up to
574 segments per command, unmapping every matching command (including
SWIOTLB bounce-back copies, since DMA_ATTR_SKIP_CPU_SYNC is not set) blocks
all submissions and completions on healthy targets sharing the adapter and
risks long IRQ-off stalls or cascading timeouts.

> @@ -305,12 +471,38 @@ static int zfcp_scsi_task_mgmt_function(struct scsi=
_device *sdev, u8 tm_flags)
>  		ret =3D fc_block_rport(rport);
>  		if (ret) {
>  			zfcp_dbf_scsi_devreset("fiof", sdev, tm_flags, NULL);
> +			/*
> +			 * Channel still running: the FCP channel may still be
> +			 * using the buffers of outstanding commands.  Do not let
> +			 * scsi_eh finish them; escalate to host reset instead.
> +			 */
> +			if (!zfcp_scsi_channel_stopped(adapter))
> +				return FAILED;
> +			/*
> +			 * Channel stopped: the hardware is done with the
> +			 * buffers.  Detach and unmap the commands so that a
> +			 * later completion or dismissal of their requests
> +			 * cannot touch a finished scpnt.
> +			 */
> +			zfcp_scsi_forget_cmnds(zfcp_sdev, tm_flags);
> +			zfcp_qdio_drain_completions(adapter->qdio);
>  			return ret;
>  		}

[Severity: High]
Can this FAST_IO_FAIL path return while zfcp_fsf_req_dismiss_all() is still
processing dismissed commands on the ERP thread?

zfcp_qdio_close() sets adapter->hw_stopped =3D 1 before
zfcp_erp_adapter_strategy_close() calls zfcp_fsf_req_dismiss_all().
Because zfcp_scsi_channel_stopped() returns true immediately once
hw_stopped is set without calling zfcp_erp_wait(), and
zfcp_qdio_drain_completions() only drains qdio->irq_tasklet, the ERP thread
can still be walking its local remove_queue after scsi_eh takes ownership:

CPU0 (task_mgmt_function)         CPU1 (ERP thread)
                                  zfcp_qdio_close()
                                    atomic_set(&adapter->hw_stopped, 1)
                                  zfcp_fsf_req_dismiss_all()
                                    zfcp_reqlist_move(..., &remove_queue)
zfcp_scsi_channel_stopped()
  hw_stopped =3D=3D 1 -> true
zfcp_scsi_forget_cmnds()
  req_list is empty
zfcp_qdio_drain_completions()
return FAST_IO_FAIL
scsi_eh frees/reuses scpnt
                                    zfcp_fsf_fcp_cmnd_handler(req)
                                      zfcp_scsi_unmap_cmnd(..., scpnt)
                                        <-- use-after-free

Calling zfcp_erp_wait(adapter) after zfcp_scsi_forget_cmnds() ensures any
in-progress dismissal finishes before returning commands to scsi_eh.

> @@ -327,6 +519,13 @@ static int zfcp_scsi_task_mgmt_function(struct scsi_=
device *sdev, u8 tm_flags)
>  	} else {
>  		zfcp_dbf_scsi_devreset("okay", sdev, tm_flags, fsf_req);
>  		zfcp_scsi_forget_cmnds(zfcp_sdev, tm_flags);
> +		/*
> +		 * A request that a completion already claimed is not visible
> +		 * to zfcp_scsi_forget_cmnds(); its completion unmaps the
> +		 * command in the QDIO tasklet, so drain that before scsi_eh can
> +		 * finish or requeue the command.
> +		 */
> +		zfcp_qdio_drain_completions(adapter->qdio);
>  	}

[Severity: High]
Does the TMF success path also race with a concurrent
zfcp_fsf_req_dismiss_all() on the ERP thread?

If an asynchronous ERP adapter close calls zfcp_fsf_req_dismiss_all() ->
zfcp_reqlist_move() before zfcp_scsi_forget_cmnds() runs, the moved
requests are invisible to zfcp_scsi_forget_cmnds().  Because this branch
only drains qdio->irq_tasklet and never calls zfcp_erp_wait(), it can
return SUCCESS while the ERP thread is still iterating remove_queue:

CPU0 (task_mgmt_function)         CPU1 (ERP thread)
                                  zfcp_fsf_req_dismiss_all()
                                    zfcp_reqlist_move(..., &remove_queue)
zfcp_scsi_forget_cmnds()
  req_list is empty
zfcp_qdio_drain_completions()
return SUCCESS
scsi_eh frees/reuses scpnt
                                    zfcp_fsf_fcp_cmnd_handler(req)
                                      zfcp_scsi_unmap_cmnd(..., scpnt)
                                      scsi_done(scpnt)
                                        <-- use-after-free / double done

Calling zfcp_erp_wait(adapter) after zfcp_scsi_forget_cmnds() prevents
returning while dismissed commands are still being unmapped or completed.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214093648.1446=
02-1-nikh1092@linux.ibm.com?part=3D2
