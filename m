Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797922054;
	b=FTAREEweDH8tZ6n5A5Sskj/d9KKfwf+EeSJZwxzQvEjHXpbGTvhZ3oxYEZ1xBRQMqrSs
	 aIJTazwoZjZLN1f6wzMkr2EQe+qalUlWZJS8PBOn0SLSq+AAxw+hOVAMPotnPyDqLccX6
	 Y14ACiQX+NthPOFVsXPfr1qx8oWgJqb764kk/GpQ7YxZ6HzkjsvmcPS8J2mHxAN71UBam
	 DoeXsYjI1ubyYpKPkUTroJh05bLJkuj6QSgVH2CGRd/NKzxOuCXgyFpusUdonnMpBjSHJ
	 i9MdgGHv4CHXKovQaulYUpWu7+NbrkiLdqUJFeBoUl42Rffw7XUdVHEHS3RgJKjs+0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797922054;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=bg5LLfcHpu5oMVkRt2tDrwsYIU3tOLeW9fhz6/TiAkc=;
	b=cix0SdI9mhQgDRgakIjbjPXwxGFxH3daFisNDmHUXoZ8yyL9s9ybsD3v7OfZUUrLfOBZ
	 VEdmiKQ8HaKMLAtpGsNVVt2vjLtthKo8rGQPehxt7zpLHpMw44SjBRVr65Jra9yLG6c3N
	 +MOQK65CFDNwXG9GnpJOItBje7+8KdcHBfHXpPVy8EM6lT3LlkMyja2oeRBE+kq6PXp3a
	 CF+MJgxJnscYg7L2dGrj30F3MP4hrAxthb96HTiCLJpHVoA082SidPXBCqmAJ4YtiKDMY
	 L/D5tvCS0LW221zMTc9fP7UbaW9M13r+Fyyl28VhVdWxATteTpzF3vV41vjC5FD8WEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YqX44vyI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3329606A31A
	for <linux-scsi@vger.kernel.org>; Tue, 22 Dec 2026 06:47:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YqX44vyI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6A8E01F000D9;
	Tue, 22 Dec 2026 06:47:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797922053;
	bh=bg5LLfcHpu5oMVkRt2tDrwsYIU3tOLeW9fhz6/TiAkc=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=YqX44vyIE+hurglW91FBMGGm+jzlLkayf/aobDhm1akU3pD/dwgUdacPVBqm17Dr+
	 OJyk2Am2q7ZrAgWs+r2/tINb5QysWld+u7lt1f2mBFu9wEXG4xy26l1hOHwlynzxtc
	 DZiTX6Hcmxxjj67NhLBPVsKXutjpAi/igqUjYj/T4vGuL39glpZ2clTcJTLNkeZ6tn
	 hZKS5ugUpf4dysFUQDKgyt8Lt9zf/P72M03003yXRS3zr6ubc1ZDHFBOUIVQHJbPfx
	 pbQHIX8q7yggCdkrLZOqeHlq7vSbzahB25iS7wo9Q+s4jqwg8qwD/7CQMGg5CGuXy7
	 IFYdIEvyjnfYQ==
Message-ID: <sashiko-outbox-283888@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] scsi: vmw_pvscsi: add validation on ring entry mask
Reply-To: sashiko-reviews@lists.linux.dev
To: "Matt Wang" <matt.wang@broadcom.com>, linux-scsi@vger.kernel.org
In-Reply-To: <20261222063325.273707-1-matt.wang@broadcom.com>
References: <20261222063325.273707-1-matt.wang@broadcom.com>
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
Date: Tue, 22 Dec 2026 06:47:33 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] scsi: vmw_pvscsi: incomplete failure cleanup in
  pvscsi_host_reset()
- [Medium] scsi: vmw_pvscsi: pvscsi_probe() calls free_irq() before IRQ
  setup on failure
- [Medium] scsi: vmw_pvscsi: missing READ_ONCE() in
  pvscsi_setup_all_rings()
- [Medium] scsi: vmw_pvscsi: missing MMIO-to-DMA barrier in
  pvscsi_setup_all_rings()
- [Low] scsi: vmw_pvscsi: missing Fixes trailer on ring mask validation
  bug fix
--

commit d69ea9dc59f1d8a279c17e3d7cb494217d0c4900
Author: Matt Wang <matt.wang@broadcom.com>

> scsi: vmw_pvscsi: add validation on ring entry mask
>
> Validate and save the PVSCSI ring buffer mask during probing, and use
> the saved value directly. Previously, an unvalidated mask could lead
> to out-of-bounds ring buffer access.
>
> Signed-off-by: Matt Wang <matt.wang@broadcom.com>

[Severity: Low]
This fixes an out-of-bounds ring buffer access introduced with the driver.
Should this include:

  Fixes: 851b164231d1 ("[SCSI] vmw_pvscsi: SCSI driver for VMware's virtual=
 HBA.")

> diff --git a/drivers/scsi/vmw_pvscsi.c b/drivers/scsi/vmw_pvscsi.c
> index 3271045a7b3da..b65bc6979351d 100644
> --- a/drivers/scsi/vmw_pvscsi.c
> +++ b/drivers/scsi/vmw_pvscsi.c

[ ... ]

> @@ -514,6 +529,25 @@ static void pvscsi_setup_all_rings(const struct pvsc=
si_adapter *adapter)
> =20
>  	pvscsi_write_cmd_desc(adapter, PVSCSI_CMD_SETUP_RINGS,
>  			      &cmd, sizeof(cmd));
> +	adapter->cmpNumEntriesLog2 =3D s->cmpNumEntriesLog2;

[Severity: Medium]
Is an MMIO-to-DMA ordering barrier missing between pvscsi_write_cmd_desc()
and reading s->cmpNumEntriesLog2 (and likewise for s->reqNumEntriesLog2
and s->msgNumEntriesLog2)?

pvscsi_write_cmd_desc() only issues writel() calls.  On arm64, writel()
emits dma_wmb() before the store, has no memory clobber in __raw_writel(),
and leaves __io_aw() empty, so the compiler or hardware can order the load
from DMA-coherent adapter->rings_state before the final MMIO write
completes.  That would read the stale 0 written by memset() and fail
pvscsi_probe() or pvscsi_host_reset().  An MMIO readback such as
pvscsi_reg_read(adapter, PVSCSI_REG_OFFSET_COMMAND_STATUS) (as in
pvscsi_setup_req_threshold()) or an explicit dma_mb()/mb() would order
the read.

> +	result =3D pvscsi_validate_cmdring_log2(adapter->cmpNumEntriesLog2,
> +					      adapter->cmp_pages,
> +					      PVSCSI_MAX_NUM_CMP_ENTRIES_PER_PAGE);
> +	if (!result) {
> +		dev_err(dev, "invalid cmpNumEntriesLog2: %u\n",
> +			adapter->cmpNumEntriesLog2);
> +		goto clear_ring_sizes;
> +	}

[Severity: Medium]
Can a double fetch of s->cmpNumEntriesLog2, s->reqNumEntriesLog2, or
s->msgNumEntriesLog2 bypass ring-size validation here?

adapter->rings_state is DMA-coherent memory writable by the device.
Because these fields are read without READ_ONCE() and passed into the
static helper pvscsi_validate_cmdring_log2(), the compiler can inline the
check and re-fetch from s->*NumEntriesLog2 or sink the store past the
branch, allowing a concurrent device write to leave an unvalidated value
in adapter->*NumEntriesLog2.  Snapshotting each field once with
READ_ONCE() into a local variable, validating it, and only then storing it
into adapter avoids the TOCTOU.

[ ... ]

> @@ -954,12 +1005,16 @@ static int pvscsi_host_reset(struct scsi_cmnd *cmd)
> =20
>  	pvscsi_reset_all(adapter);
>  	adapter->use_msg =3D use_msg;
> -	pvscsi_setup_all_rings(adapter);
> -	pvscsi_unmask_intr(adapter);
> +	rings_ready =3D pvscsi_setup_all_rings(adapter);
> +	if (rings_ready) {
> +		pvscsi_unmask_intr(adapter);
> +	} else {
> +		pvscsi_mask_intr(adapter);
> +	}
> =20
>  	spin_unlock_irqrestore(&adapter->hw_lock, flags);
> =20
> -	return SUCCESS;
> +	return rings_ready ? SUCCESS : FAILED;
>  }

[Severity: Medium]
Does the failure path in pvscsi_host_reset() leave the adapter in a broken
state for subsequent I/O and interrupts?

When pvscsi_setup_all_rings() fails, it zeroes adapter->*NumEntriesLog2,
but pvscsi_host_reset() does not call ll_adapter_reset(adapter) to detach
partially configured rings, leaves adapter->use_msg restored to true, and
does not gate later ring accesses.  Returning FAILED from
eh_host_reset_handler does not stop further I/O on the host (for instance,
scsi_ioctl_reset() for SG_SCSI_RESET_HOST immediately restarts host queues
without offlining devices).  With reqNumEntriesLog2 =3D=3D 0, (1 << 0) is 1
and MASK(0) is 0, so pvscsi_queue_ring() can queue a command into
req_ring[0] while interrupts are masked, hanging it until timeout.  A
racing or shared ISR can also run pvscsi_process_completion_ring() and
schedule pvscsi_process_msg_ring() with zeroed log2 sizes.  Calling
ll_adapter_reset(adapter), clearing adapter->use_msg, and tracking a
rings-ready state checked before ring operations would prevent this.

[ ... ]

> @@ -1489,7 +1544,11 @@ static int pvscsi_probe(struct pci_dev *pdev, cons=
t struct pci_device_id *id)
>  	 * From this point on we should reset the adapter if anything goes
>  	 * wrong.
>  	 */
> -	pvscsi_setup_all_rings(adapter);
> +	if (!pvscsi_setup_all_rings(adapter)) {
> +		dev_err(&pdev->dev, "failed to initialize PVSCSI rings\n");
> +		error =3D -EINVAL;
> +		goto out_reset_adapter;
> +	}

[Severity: Medium]
Does jumping to out_reset_adapter here call free_irq() before any IRQ has
been requested?

out_reset_adapter falls through to out_release_resources, which calls
pvscsi_shutdown_intr(adapter).  Because neither pci_alloc_irq_vectors()
nor request_irq() has run yet, pvscsi_shutdown_intr() unconditionally
calls free_irq(pci_irq_vector(adapter->dev, 0), adapter) and triggers a
WARN in __free_irq() for trying to free an already-free IRQ.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222063325.2737=
07-1-matt.wang@broadcom.com?part=3D1
