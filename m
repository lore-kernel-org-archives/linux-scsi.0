Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797879147;
	b=KduIwHp8xBBpY7/oSCutmdoDZa9bp5NI3ujAyMIGAIQGDYB0vRlWPFDQyz2XR4adJUqk
	 qKtOr+1ZJNpwIJO0L4Z6AF9uxA0J2pcnPCPvRL+g2djCCwXod16zLmyQIf8Ql7EoGUgil
	 57bnMTQmH98+01Rbpzqppky5nFb/RHdoGDjNXVqRc1ClyFvRFm8/7Oh9BfGygKW+9b5K3
	 cillREEL97hFNd64C8tBzxJ5vkYLyAQt032X6xIkpMM9iSPo4kqaQva6N8vwRaiWBsfW6
	 88aoMMG6Bj9pMEU1RUxNyCmD0CJlhH9Bf9e8SA90qkwuqAXri4XA3Oz2utszsErzMCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797879147;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=CLmEOkeQIPL67ySyIH7KI+2yNldl9cPKAYhobmPjZWw=;
	b=x93HhPtV2LLSkcsBTY1toYEq12zlarSnJfhqsa+5gxxoJjK86AqfyYF50tVoNuRyD3TG
	 2WXc95jwAhparxCExvl6zkRuEPkAGVAcBbscS0nWetFVzuNvyfgiXJcX4A6FIZyw2Pm9U
	 fL5+claNTS4DWPpH4V+CBJugFNo+kQ0AYKxVyBLRvONIf4btdTDPn/V6oShXWN+GbHS6N
	 tJVh7nGIhcAD0BF0qAkETjobRRYOcZGDWCvhv1YVLKipRGqDkp4B5A156ejPNa29ryRcq
	 EGBnLeKNgKQUkPc+sQQvj1mgZqf2A5+JfbI9ef0FC3nb4xILjPWYc4ERA/ZgYj32vZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eanBeUm2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45258606A690
	for <linux-scsi@vger.kernel.org>; Mon, 21 Dec 2026 18:52:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eanBeUm2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 10DD11F000DC;
	Mon, 21 Dec 2026 18:52:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797879147;
	bh=CLmEOkeQIPL67ySyIH7KI+2yNldl9cPKAYhobmPjZWw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=eanBeUm2+ess/8j+s8cNfwQtZeQjVgD6tmFRFhmA+JC5C/ql6fhUjGh1kxHTs1gmO
	 LV3F0b8AMpdzq3YBCx3JP5nxzQ9+08grxnc1K70/yhcmoRyFZYwTlyGpknRvhlxtmr
	 SvuK1SvVbOgEuuWNRla2jXkoPpZYijNdVVgrg/0zj8tWLhKOqEwYqzZ3qDbUCzwIkA
	 ZpkJ/34duP18CJwXWMnz39R+dsl1xD6O3OR/N9ZQ5unHh3NPNr0yGUOShmffddZyPS
	 8w9cc2wnk/eJ+LNyMd8OpB1pv061rVWsvSNRayAxNdYnIKjzzYerAAQGOUajcvirwK
	 Sw8R4j4zyOTqw==
Message-ID: <sashiko-outbox-282595@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH AUTOSEL 7.3-6.12] scsi: lpfc: Rework I/O flush ordering
 when unloading driver
Reply-To: sashiko-reviews@lists.linux.dev
To: "Sasha Levin" <sashal@kernel.org>
Cc: linux-scsi@vger.kernel.org
In-Reply-To: <20261221171316.1184659-546-sashal@kernel.org>
References: <20261221171316.1184659-1-sashal@kernel.org>
 <20261221171316.1184659-546-sashal@kernel.org>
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
Date: Mon, 21 Dec 2026 18:52:26 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] scsi: lpfc: ring_lock self-deadlock and missing hbalock on SLI4
  unload abort
--

commit 46a4b6e6f7aed1fded3e0ab565a76327df2df533
Author: Nigel Kirkland <nkirkland2304@gmail.com>

scsi: lpfc: Rework I/O flush ordering when unloading driver

This commit avoids cancelling ELS IOCBs that return IOCB_ABORTING during
unload, flushes phba->wq in lpfc_pci_remove_one_s4(), and moves
lpfc_free_iocb_list() to the end of lpfc_sli4_hba_unset().

Link: https://patch.msgid.link/20261013001648.62289-6-nkirkland2304@gmail.c=
om

> diff --git a/drivers/scsi/lpfc/lpfc_init.c b/drivers/scsi/lpfc/lpfc_init.c
> index 23355f12fbffa..8682f5a445d29 100644
> --- a/drivers/scsi/lpfc/lpfc_init.c
> +++ b/drivers/scsi/lpfc/lpfc_init.c
> @@ -13514,6 +13514,9 @@ lpfc_sli4_hba_unset(struct lpfc_hba *phba)
>  	/* Stop the SLI4 device port */
>  	if (phba->pport)
>  		phba->pport->work_port_events =3D 0;
> +
> +	/* All IO completed and queues released. Free the IOCBs. */
> +	lpfc_free_iocb_list(phba);
>  }
> =20
>  /*
> @@ -14948,11 +14951,20 @@ lpfc_pci_remove_one_s4(struct pci_dev *pdev)
> =20
>  	/* Perform scsi free before driver resource_unset since scsi
>  	 * buffers are released to their corresponding pools here.
> +	 * lpfc_sli4_hba_unset() issues aborts via lpfc_sli_hba_iocb_abort(),
> +	 * which allocates abort IOCBs from phba->lpfc_iocb_list; the pool
> +	 * must still exist, so lpfc_free_iocb_list() runs only after unset.
>  	 */
>  	lpfc_io_free(phba);
> -	lpfc_free_iocb_list(phba);
> -	lpfc_sli4_hba_unset(phba);
> =20
> +	/* Flush the PHBA WQ - there could be a race with ELS IOs while lpfc
> +	 * is unloading.  This stops a race between completions, aborts and
> +	 * resource recovery.
> +	 */
> +	if (phba->wq)
> +		flush_workqueue(phba->wq);
> +
> +	lpfc_sli4_hba_unset(phba);

[Severity: High]
Can deferring lpfc_free_iocb_list() until after lpfc_sli_hba_iocb_abort()
trigger a self-deadlock on pring->ring_lock during SLI4 unload?

Previously, lpfc_free_iocb_list() emptied phba->lpfc_iocb_list before
lpfc_sli4_hba_unset(), so __lpfc_sli_get_iocbq() returned NULL and
lpfc_sli_issue_abort_iotag() exited early with IOCB_NORESOURCE.  With the
pool still populated, any non-aborting IOCB left on pring->txcmplq while
the PCI channel is online reaches the recursive lock:

lpfc_sli4_hba_unset()
  lpfc_sli_hba_iocb_abort()
    lpfc_sli_abort_iocb_ring()
      spin_lock_irq(&pring->ring_lock)
      lpfc_sli_issue_abort_iotag()
        __lpfc_sli_get_iocbq()             <-- hbalock not held
        spin_lock_irqsave(&pring->ring_lock, ...)  <-- self-deadlock

On SLI4, lpfc_sli_abort_iocb_ring() holds pring->ring_lock instead of
phba->hbalock, and lpfc_sli_issue_abort_iotag() resolves the same ring via
lpfc_sli4_calc_ring() and re-acquires pring->ring_lock, locking up the CPU
with interrupts disabled.

In addition, __lpfc_sli_get_iocbq() (and __lpfc_sli_release_iocbq() on
error) hits lockdep_assert_held(&phba->hbalock) and mutates
phba->lpfc_iocb_list without hbalock while interrupts and worker_thread
are still active.

On SLI4, lpfc_sli_abort_iocb_ring() needs to collect the IOCBs under
pring->ring_lock, drop it, and hold phba->hbalock across
lpfc_sli_issue_abort_iotag(), matching lpfc_els_abort().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221171316.1184=
659-546-sashal@kernel.org?part=3D1
