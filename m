Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798190741;
	b=h5FbtiJ4b9f8fPUHNscx3QeIViUWtbaTzbKc1CqtRwHMb4sQA8pddM4DsxkLJMOQjepV
	 WCoOGToKGI8u9AaJy/duKqMY2JNXmWvDdcBtgEQCvuJSlJ9zyrjZVHSNY1VCEm98qLSJp
	 j7U2M839hs68S9EoJCxUOId//4FR0j/5N8HnGA3DOyFWDMJIjMLS3du5UIshl2Cf9BExO
	 gp6QUwVOL027hN5ieekumy0V+DGxAxTWkTGCicLOlgjU5AbwpbSLJQOLXYJ+iEthIm5wR
	 5xqfw2kUaNe7BctlkUrXvAsPgvb/AChvflUKUHUoviDlTGRq6y3fSweTtdoRrekpNeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798190741;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=7zplQNqT1MVrweZR+YWG81K/4T1FP53dH2bvAn7MRMo=;
	b=Kd0hd7r3TfofvLvZg8izmak0K+CMWUIX6FzcgGWffHCUZt9VpX1sIMqx0+R/HI74aVig
	 4JQ1gCQO4MEjFJmSRZhP3++xjaYXhocjx2SFDyTXcA7qDhM40tEdnmhhPfYG2URmx8GSz
	 9AhxUkeQ1vt/m1os1ZDD3bmY3ux6C+3QoPyLC1psO9h/LYhyhY2yttccAN4+ggMJhAvkz
	 NPIgBlAYWqKfBEzwYGXHJYPWP2xzkltB8+W49DcertUJ1YKVUwVCotAoyJb1dSf/HBrmy
	 u+kils75bTZonZRprQ9STuXJBkF55YLsC1X5Alw27BR8EAw/Z2NVh0+//Bq/64aeVtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=APWCOduz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC3C7606A31A
	for <linux-scsi@vger.kernel.org>; Fri, 25 Dec 2026 09:25:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=APWCOduz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5F95B1F000D9;
	Fri, 25 Dec 2026 09:25:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798190740;
	bh=7zplQNqT1MVrweZR+YWG81K/4T1FP53dH2bvAn7MRMo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=APWCOduzXA4SxCrxvHL9zPiRtfr8OdDF8+B+gU7z1fFGJEhfqRYYXUrImXFBLBjuf
	 8gg2RU/dLX3CvtydxjnhrmsJklFAmghsCWYV5IvjH8Z+I2bBbALVsYO++gNIBKmgLd
	 5gQuPmuwpDAZne51gs9dR/aVgAel5vUbase9xc3AbEO0308ytQTg0IH56MrfYFqyXi
	 h/IKeTFtrE3pUb6k67l/cJNiOUAIqMQb04iHrxxDTQg89Ed6a7lQtJ/dKrjjM/T1t4
	 TOdZ5rTXDNVwa+1VovjSBiOp5Vm989TAUGmpb1UBwnQaGee17kT6MBehYkum2iBXIe
	 ZvGnGA23wBhMw==
Message-ID: <sashiko-outbox-288102@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] scsi: hisi_sas: Use threaded IRQ for v1 CQ completions
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ginger Li" <ginger.jzllee@gmail.com>
Cc: linux-scsi@vger.kernel.org
In-Reply-To: <20261225091116.37845-1-ginger.jzllee@gmail.com>
References: <20261225091116.37845-1-ginger.jzllee@gmail.com>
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
Date: Fri, 25 Dec 2026 09:25:39 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] scsi: hisi_sas: missing cq->irq_no init in
  interrupt_init_v1_hw()
- [Medium] scsi: hisi_sas: per-IO kthread latency and empty IRQs on v1
  single-queue CQ
- [Low] scsi: hisi_sas: inaccurate Fixes trailers and dropped words in
  commit message
--

commit fb59b08da2079c6d0742f1e54cf94229ddd503d4
Author: Ginger Li <ginger.jzllee@gmail.com>

> scsi: hisi_sas: Use threaded IRQ for v1 CQ completions
>
> cq_interrupt_v1_hw() completes slots in hard-IRQ context while holding
> hisi_hba->lock. The shared core takes sas_dev->lock and hisi_hba->lock
> with plain spin_lock() in process context, so a completion interrupt can
> spin on a lock held by the interrupted submission path. In addition,
> cq_interrupt_v1_hw() calls slot_complete_v1_hw(), which further calls
> hisi_sas_slot_index_free(). It takes hisi_hba->lock again, causing a
> potential self-deadlock if the slot idx falls within the
> HISI_SAS_RESERVED_IPTT range.
>
> This patch splits the handler as v2 and v3 do. The hard-IRQ part acknowle=
dges
> returns IRQ_WAKE_THREAD. The threaded handler registered with completes t=
he
> queue without hisi_hba->lock, which should be safe since the thread
> serializes access to the queue pointer.
>
> This potential bug was found by an experimental static analyzer
> for concurrency bugs. The fix was assisted by an AI assistant (Claude).
>
> Fixes: 64d631873258 ("scsi: hisi_sas: lock sensitive regions when servici=
ng CQ interrupt")
> Fixes: 27a3f2292ea2 ("hisi_sas: Add cq interrupt handler")
> Signed-off-by: Ginger Li <ginger.jzllee@gmail.com>

[Severity: Low]
Does 27a3f2292ea2 ("hisi_sas: Add cq interrupt handler") actually
introduce either deadlock?  At that commit cq_interrupt_v1_hw() and
hisi_sas_slot_task_free() did not take hisi_hba->lock, and sas_dev->lock
did not exist.

The hisi_hba->lock self-deadlock came from e85d93b21267 ("scsi: hisi_sas:
Use device lock to protect slot alloc/free") taking hisi_hba->lock in the
slot-free path alongside 64d631873258 ("scsi: hisi_sas: lock sensitive
regions when servicing CQ interrupt").  The hard-IRQ versus process-context
deadlock came from e9dc5e11c97e ("scsi: hisi_sas: replace
spin_lock_irqsave/spin_unlock_restore with spin_lock/spin_unlock") after
81f338e9709d ("scsi: hisi_sas: use threaded irq to process CQ interrupts")
converted only v2 and v3.  Replacing the 27a3f2292ea2 tag with Fixes tags
for e85d93b21267 and e9dc5e11c97e would target stable backports accurately.

Also, the second paragraph drops words in two sentences ("acknowledges
returns IRQ_WAKE_THREAD" and "registered with completes the queue").

> diff --git a/drivers/scsi/hisi_sas/hisi_sas_v1_hw.c b/drivers/scsi/hisi_s=
as/hisi_sas_v1_hw.c
> index 5fcb8d5002f52..41fb1ebcb0fae 100644
> --- a/drivers/scsi/hisi_sas/hisi_sas_v1_hw.c
> +++ b/drivers/scsi/hisi_sas/hisi_sas_v1_hw.c

[ ... ]

> @@ -1522,11 +1520,19 @@ static irqreturn_t cq_interrupt_v1_hw(int irq, vo=
id *p)
>  	/* update rd_point */
>  	cq->rd_point =3D rd_point;
>  	hisi_sas_write32(hisi_hba, COMPL_Q_0_RD_PTR + (0x14 * queue), rd_point);
> -	spin_unlock(&hisi_hba->lock);
> =20
>  	return IRQ_HANDLED;
>  }
> =20
> +static irqreturn_t cq_interrupt_v1_hw(int irq, void *p)
> +{
> +	struct hisi_sas_cq *cq =3D p;
> +
> +	hisi_sas_write32(cq->hisi_hba, OQ_INT_SRC, 1 << cq->id);
> +
> +	return IRQ_WAKE_THREAD;
> +}
> +
>  static irqreturn_t fatal_ecc_int_v1_hw(int irq, void *p)
>  {
>  	struct hisi_hba *hisi_hba =3D p;

[Severity: Medium]
Does moving v1 completions into an IRQF_ONESHOT thread regress per-I/O
latency and add empty wakeups?

Unlike v2 and v3, v1 sets OQ_INT_COAL_CNT to 1 in init_reg_v1_hw() and
never sets shost->nr_hw_queues, so scsi_mq_setup_tags() routes all SCSI
I/O through cq[0].  Every individual completion on cq[0] now pays a
kthread wakeup and scheduler dispatch while the other queue_count - 1
CQ threads sit idle.

In addition, acking OQ_INT_SRC here and reading COMPL_Q_0_WR_PTR only
after cq_thread_v1_hw() is scheduled widens the ack-to-read window.
Completions arriving in that gap latch a pending IRQ while masked by
IRQF_ONESHOT, get drained in the current run, and then fire a second
empty cq_thread_v1_hw() wakeup as soon as the IRQ is unmasked.

[ ... ]

> @@ -1656,8 +1662,9 @@ static int interrupt_init_v1_hw(struct hisi_hba *hi=
si_hba)
>  		if (irq < 0)
>  			return irq;
> =20
> -		rc =3D devm_request_irq(dev, irq, cq_interrupt_v1_hw, 0,
> -				      DRV_NAME " cq", &hisi_hba->cq[i]);
> +		rc =3D devm_request_threaded_irq(dev, irq, cq_interrupt_v1_hw,
> +					       cq_thread_v1_hw, IRQF_ONESHOT,
> +					       DRV_NAME " cq", &hisi_hba->cq[i]);
>  		if (rc) {
>  			dev_err(dev, "irq init: could not request cq interrupt %d, rc=3D%d\n",
>  				irq, rc);

[Severity: High]
Does this leave hisi_hba->cq[i].irq_no at 0, causing a use-after-free of
struct sas_task during abort or timeout handling?

Unlike interrupt_init_v2_hw() and interrupt_init_v3_hw(), this loop never
assigns hisi_hba->cq[i].irq_no =3D irq.  Because v1 has no poll queues,
hisi_sas_sync_cq() calls synchronize_irq(0), which is a no-op on arm64
and does not wait for cq_thread_v1_hw() to finish:

CPU0                              CPU1
cq_thread_v1_hw()
  slot_complete_v1_hw()
    task->task_state_flags |=3D
      SAS_TASK_STATE_DONE
    (preempted)
                                  hisi_sas_abort_task()
                                    hisi_sas_sync_cq(cq)
                                      synchronize_irq(0)  /* no-op */
                                    return TMF_RESP_FUNC_COMPLETE
                                  libsas frees struct sas_task
    hisi_sas_slot_task_free()
    task->task_done(task)  <-- use-after-free

Initializing hisi_hba->cq[i].irq_no =3D irq fixes the missed wait, though
doing so will expose v1 to the pre-existing sleep-in-atomic bug in
hisi_sas_abort_task(), which calls hisi_sas_sync_cq() while holding
task->task_state_lock.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261225091116.3784=
5-1-ginger.jzllee@gmail.com?part=3D1
