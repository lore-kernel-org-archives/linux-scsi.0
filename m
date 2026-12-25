Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798190705;
	b=LaU2ekwNzJGQiBPg8gdSlyFbrfU8LKcVUCHZSnXopLANcZ8aJ2NS4tt7Z2RWXwZyjG9f
	 6OrR/DWrMQ4K9qEKu3wDlGZRZotxLEPzDNZWb0EGb3BZmhDOHmZ/EG7b1dm8zfZXHfNJh
	 SvRqy9bMnIbZFIa6ykngED2u8SN011K+9ZKoVzM0HGVfusW6v3q/OCw8Wz9vzCPKkC7K9
	 coO9pjPwhUf5EpoY5imNeVXtUz4btIW7RIvipaXO3LnpjcYRBKGBOwNZ2h9/xrH24e+Di
	 3vU+bzWlJHV9M4JuglWi5GtrIyzI9BQKNgrfkyj0c6nIsYut1IcngaM/moGRiLNzBow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798190705;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ceM+JJQUJNOl/sfsZJ9JmV91LRy8AWLhcTC983wxoDI=;
	b=EOCGl2Dofr9Y0J5ZEa3ZPEp8pnWkX/ruxUApITyLBYSn0zVHiULaPmKNpbpexDQCcLqv
	 Csf6rTEwVrhdSl/3ZLCTTRnybIa3MmwO/G0IqsTZv//WVWfvHEiphR4NP7cdIQYFhj0iz
	 qzhn/LNJmAp8GY0MVjQ5B5Mu4dOaX6KJVJj+CeQQ6vvo7jZaxyF7Powx5hWRfBey5ZJe1
	 9bF/Ucs+uqUt9z4LMQtvbNM5JRRRjW7zry+L/+uV0wFLVI0CJGjn+hn+Ba02ZMjUhTRTy
	 0sBUJqIpup3nFR4Oufr3nyWAmX+4O91GRgjX2VQ095X9aQO8rsH0E3MF4hH63jrf4OQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XNOyPpUW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89A6B606A31A
	for <linux-scsi@vger.kernel.org>; Fri, 25 Dec 2026 09:25:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XNOyPpUW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1CC7F1F000DA;
	Fri, 25 Dec 2026 09:25:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798190705;
	bh=ceM+JJQUJNOl/sfsZJ9JmV91LRy8AWLhcTC983wxoDI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=XNOyPpUWh9lC/gIoHcxlXPZfR5uwwPZbjTMNqsdSMEE475QwKgVdhPpu7sJWRj/Y6
	 4d6JEVLGd/uk0kPikG0fLJ5ptUdNUQM6p7MP/Jqnie++b1fDwIoZmR3yNiZdnaWHVO
	 PpoQH9DXUzBN/enjEnloGS77H0sF/tZDtn/MskEtiY0Gv2cvjmBoB0ba2nbv8VC9r2
	 dh1j4QIU6N/+dQRcluL5UDoymSQABvAROIErDjURdQDJXxyGth27pPukjVwbbu83HD
	 h/tFJyIWxh2vq3LntlIB5kGtqxVF8FDMHB2p9ZMR2RBVGubTvitbwl+wB23Rm4mK+5
	 dAegB6otQ4G4g==
Message-ID: <sashiko-outbox-288100@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] scsi: hisi_sas: Use threaded IRQ for v1 CQ completions
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ginger Li" <ginger.jzllee@gmail.com>
Cc: linux-scsi@vger.kernel.org
In-Reply-To: <20261225090947.37736-1-ginger.jzllee@gmail.com>
References: <20261225090947.37736-1-ginger.jzllee@gmail.com>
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
Date: Fri, 25 Dec 2026 09:25:04 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] scsi: hisi_sas: missing cq->irq_no init in
  interrupt_init_v1_hw()
- [Medium] scsi: hisi_sas: per-IO threaded IRQ latency regression with
  OQ_INT_COAL_CNT=3D1
- [Low] scsi: hisi_sas: wrong Fixes trailer 27a3f2292ea2 in commit
  message
- [Low] scsi: hisi_sas: missing technical tokens in commit message
  paragraph 2
--

commit f161a575672aa16fd54836eada2443924b79d550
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

[Severity: Low]
These two sentences look like they dropped a couple of words: "acknowledges
OQ_INT_SRC and returns IRQ_WAKE_THREAD" and "registered with IRQF_ONESHOT
completes".

> This potential bug was found by an experimental static analyzer
> for concurrency bugs. The fix was assisted by an AI assistant (Claude).
>
> Fixes: 64d631873258 ("scsi: hisi_sas: lock sensitive regions when servici=
ng CQ interrupt")
> Fixes: 27a3f2292ea2 ("hisi_sas: Add cq interrupt handler")
> Signed-off-by: Ginger Li <ginger.jzllee@gmail.com>

[Severity: Low]
Did 27a3f2292ea2 ("hisi_sas: Add cq interrupt handler") introduce either
deadlock?  At that commit, cq_interrupt_v1_hw() did not take hisi_hba->lock
and hisi_sas_main.c did not use plain spin_lock() against hard-IRQ users.

The hard-IRQ versus process-context deadlock came from e9dc5e11c97e ("scsi:
hisi_sas: replace spin_lock_irqsave/spin_unlock_restore with
spin_lock/spin_unlock"), and the recursive hisi_hba->lock acquisition in
hisi_sas_slot_task_free() came from e85d93b21267 ("scsi: hisi_sas: Use
device lock to protect slot alloc/free") alongside 64d631873258 ("scsi:
hisi_sas: lock sensitive regions when servicing CQ interrupt").  Should the
second Fixes tag be replaced with those two commits?

> diff --git a/drivers/scsi/hisi_sas/hisi_sas_v1_hw.c b/drivers/scsi/hisi_s=
as/hisi_sas_v1_hw.c
> index 5fcb8d5002f52..41fb1ebcb0fae 100644
> --- a/drivers/scsi/hisi_sas/hisi_sas_v1_hw.c
> +++ b/drivers/scsi/hisi_sas/hisi_sas_v1_hw.c

[ ... ]

> +static irqreturn_t cq_interrupt_v1_hw(int irq, void *p)
> +{
> +	struct hisi_sas_cq *cq =3D p;
> +
> +	hisi_sas_write32(cq->hisi_hba, OQ_INT_SRC, 1 << cq->id);
> +
> +	return IRQ_WAKE_THREAD;
> +}

[Severity: Medium]
Does waking the IRQ thread on every completion regress per-I/O latency on
v1 hardware?

Unlike v2 and v3, which coalesce interrupts with OQ_INT_COAL_CNT set to 3
and 10, init_reg_v1_hw() programs OQ_INT_COAL_CNT to 1.  Moving completion
out of hard-IRQ context into an IRQF_ONESHOT thread therefore adds a kthread
wakeup, scheduler round-trip, and IRQ mask/unmask to every single completed
I/O, which hits synchronous and low-queue-depth workloads hardest.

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

[Severity: High]
Does interrupt_init_v1_hw() also need to store irq in hisi_hba->cq[i].irq_no
before registering the threaded handler?

Unlike interrupt_init_v2_hw() and interrupt_init_v3_hw(), v1 leaves
cq->irq_no as 0.  During abort or timeout recovery, hisi_sas_sync_cq() calls
synchronize_irq(cq->irq_no), which becomes synchronize_irq(0) and fails to
wait for a preempted cq_thread_v1_hw():

CPU0                              CPU1
sas_execute_tmf()
  hisi_sas_tmf_aborted()
    hisi_sas_sync_cq(cq)          cq_thread_v1_hw()
      synchronize_irq(0)            slot_complete_v1_hw()
    slot->task =3D NULL
  sas_free_task(task)
                                      task->task_done(task)
                                        <-- use-after-free

Because cq_thread_v1_hw() is now a preemptible thread, libsas can free
struct sas_task while slot_complete_v1_hw() is still accessing it.  Note
that populating cq->irq_no will also make hisi_sas_abort_task() hit
synchronize_irq() while holding a spinlock, so that pre-existing caller may
need attention alongside it.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261225090947.3773=
6-1-ginger.jzllee@gmail.com?part=3D1
