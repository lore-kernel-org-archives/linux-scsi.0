Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797203872;
	b=vlUDEZ9k2GM/mDbCoe4vJt5gxiGmTmu+JwbSNGDHspQPtoabHVgfq2Z8fSMqytbC7Mrp
	 EzKeB5ZlNl9KfU0miOCOm6cUkwptNg6Y4ur9bwIqisa14gNPyRTNGwwpX7vFVVIlReKdm
	 P11CObV9D7IXRgP0Gdn1VdnMmscmKCH2p9I5I6RSiD9yWD3o6B3SQqhJkdgEc/LiCF8Jk
	 Op1qoFz5wyYg15MNT22kLjql2ZnZhrq5HBWSenw38MggK/OtEVD3AjwIlJbVqyNN9EMnQ
	 uy2sR4LEz2euo5PO3jFuXdGy2NZnMu1ZK7TF6BA/ML0N0PwRGZgL2KBKKx0p4keVXbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797203872;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=5MRazopy/ZEyn/qU9r+L3bJvSJdSNc/iB+oqZo6mW2M=;
	b=eJthGuehDCSHCtfEidNhwtJxPokCM2Oed/BagjV+Pm2LGcEKUW0BYcGq1GPc9r8NUtxL
	 0dyi3wNlbWYyiSo/dyzFWRbenAK0nwsfqyKTQywxuqJ3/VFhGmF+G3a3XBcUopC21twqc
	 Pc6DMyvu44r+6zQkFUcfxb33YBrHMceYXbPBLt5l5YygI3PMDwGQzoCssqYYyLm/n2BG1
	 9hb+ZC8LPWXMoceud6jwslg44nMeuj/xjCOdGuIj9S/Q7naOtaJWFH3Ock9z+NY3cg7J7
	 xq9vs7YU0LOr6DefpgWIIAmfIl0XHtjjEaIW8BGCG8M+gQklk5Ka4O7Mm7MO1aFiK5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WorJE5F7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DAAF7606A31D
	for <linux-scsi@vger.kernel.org>; Sun, 13 Dec 2026 23:17:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WorJE5F7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8BA4F1F01562;
	Sun, 13 Dec 2026 23:17:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797203872;
	bh=5MRazopy/ZEyn/qU9r+L3bJvSJdSNc/iB+oqZo6mW2M=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=WorJE5F7RJZOv3K8C1Jm1Sxxb4/dQ4lovDDdSTli9pwpkQ2VoDgbI+xpRjPZXub4x
	 UVP4xruC9h0l12r2DBJzxaLPE4ZjSHF5DF5PisIO60oLezmEf/NvIJJWfVziVZkaZ4
	 OxHV10wPjORWdnS6BovGvTSJW3SCJCsPhgrkQRiVbXh5n7uegzFM5Cl68grGLI7LI3
	 Op3I9C0Z+dHMVb8SM9j7Heam0zMEIcDubbsHzl4b8aYEt7aYTt8WTxlGc/SkpLIJzY
	 CPq8rjY43/hyu0whrZAXbsBcdfeTdMhjjHe6HtFet/qsk1OhlkPAdAiZbv5adRW1Zb
	 b+uVAXiw+z1dQ==
Message-ID: <sashiko-outbox-267429@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 09/16] lpfc: Improve locking in lpfc_els_abort error
 exit path
Reply-To: sashiko-reviews@lists.linux.dev
To: "Nigel Kirkland" <nkirkland2304@gmail.com>, linux-scsi@vger.kernel.org
In-Reply-To: <20261213233022.89178-10-nkirkland2304@gmail.com>
References: <20261213233022.89178-1-nkirkland2304@gmail.com>
 <20261213233022.89178-10-nkirkland2304@gmail.com>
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
Date: Sun, 13 Dec 2026 23:17:52 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] scsi: lpfc: unconditional list removal in lpfc_els_abort() on
  unload error
- [Medium] scsi: lpfc: disjoint-lock cmd_flag data race can underflow
  txcmplq_cnt on SLI4
- [Low] scsi: lpfc: missing Fixes trailer for bf81e9cd1767 in commit
  message
--

commit b9a9f36f3fe66c470251292af6c410c350f10f4e
Author: Nigel Kirkland <nkirkland2304@gmail.com>

> lpfc: Improve locking in lpfc_els_abort error exit path
>
>         Enhance lock protection in an lpfc_els_abort error path when
>         removing an iocb from txcmplq during unload.
>
> Signed-off-by: Nigel Kirkland <nkirkland2304@gmail.com>

[Severity: Low]
This fixes unlocked txcmplq removal and missing queue accounting in
lpfc_els_abort().  Should it include:

  Fixes: bf81e9cd1767 ("scsi: lpfc: Clear deferred RSCN processing flag whe=
n driver is unloading")

> diff --git a/drivers/scsi/lpfc/lpfc_nportdisc.c b/drivers/scsi/lpfc/lpfc_=
nportdisc.c
> index 7d53d3c88aa72..45758a39727b6 100644
> --- a/drivers/scsi/lpfc/lpfc_nportdisc.c
> +++ b/drivers/scsi/lpfc/lpfc_nportdisc.c
> @@ -271,7 +271,6 @@ lpfc_els_abort(struct lpfc_hba *phba, struct lpfc_nod=
elist *ndlp)
>  		spin_lock_irq(&phba->hbalock);
>  		list_del_init(&iocb->dlist);
>  		retval =3D lpfc_sli_issue_abort_iotag(phba, pring, iocb, NULL);
> -		spin_unlock_irq(&phba->hbalock);
> =20
>  		/* An abort that fails here is just cancelled when the driver is
>  		 * going offline.  However, if the abort failure is because the
> @@ -280,9 +279,17 @@ lpfc_els_abort(struct lpfc_hba *phba, struct lpfc_no=
delist *ndlp)
>  		 */
>  		if (test_bit(FC_UNLOADING, &phba->pport->load_flag) &&
>  		    retval && retval !=3D IOCB_ABORTING) {
> +			if (phba->sli_rev =3D=3D LPFC_SLI_REV4)
> +				spin_lock(&pring->ring_lock);
>  			list_del_init(&iocb->list);
> +			if (iocb->cmd_flag & LPFC_IO_ON_TXCMPLQ)
> +				pring->txcmplq_cnt--;
> +			iocb->cmd_flag &=3D ~LPFC_IO_ON_TXCMPLQ;
>  			list_add_tail(&iocb->list, &drv_cmpl_list);
> +			if (phba->sli_rev =3D=3D LPFC_SLI_REV4)
> +				spin_unlock(&pring->ring_lock);
>  		}
> +		spin_unlock_irq(&phba->hbalock);
>  	}

[Severity: Medium]
Can this queue an already-completed iocb onto drv_cmpl_list for double
completion?

LPFC_IO_ON_TXCMPLQ only gates txcmplq_cnt--, while list_del_init() and
list_add_tail() run unconditionally.  During unload, lpfc_do_work is still
active and on SLI4 lpfc_sli_process_sol_iocb() dequeues the iocb under
pring->ring_lock alone:

CPU0 (unload)                     CPU1 (lpfc_do_work)
lpfc_els_abort()
  unlock(ring_lock); unlock(hbalock)
                                  lpfc_sli_process_sol_iocb()
                                    lock(ring_lock)
                                    lpfc_sli_iocbq_lookup()
                                      del from txcmplq
                                      clear LPFC_IO_ON_TXCMPLQ
                                    unlock(ring_lock)
                                    cmd_cmpl(iocb)
  lock(hbalock)
  lpfc_sli_issue_abort_iotag() -> err
  lock(ring_lock)
  list_del_init(&iocb->list)      <-- already dequeued
  list_add_tail(&iocb->list, &drv_cmpl_list)
  unlock(ring_lock); unlock(hbalock)
  lpfc_sli_cancel_iocbs()         <-- double completion / release

Running lpfc_sli_cancel_iocbs() on an iocb whose completion is already in
flight can double free its ELS DMA buffers or splice stack-local
drv_cmpl_list into phba->lpfc_iocb_list when lpfc_sli_release_iocbq()
returns it to the free pool.

Moving list_del_init(), the LPFC_IO_ON_TXCMPLQ clear, and list_add_tail()
inside the LPFC_IO_ON_TXCMPLQ check would avoid touching already-dequeued
entries.

[Severity: Medium]
Can a data race on iocb->cmd_flag resurrect LPFC_IO_ON_TXCMPLQ and
underflow pring->txcmplq_cnt on SLI4?

cmd_flag is a plain u32 updated under disjoint locks on SLI4:
lpfc_sli_issue_abort_iotag() clears LPFC_DRIVER_ABORTED on error under
phba->hbalock alone (after dropping pring->ring_lock), while
lpfc_sli_iocbq_lookup() clears LPFC_IO_ON_TXCMPLQ under pring->ring_lock:

CPU0 (unload)                     CPU1 (lpfc_do_work)
lpfc_sli_issue_abort_iotag()
  [holds hbalock only]
  unlock(ring_lock)
  load cmd_flag (0x208)
                                  lpfc_sli_process_sol_iocb()
                                    lock(ring_lock)
                                    lpfc_sli_iocbq_lookup()
                                      cmd_flag &=3D ~LPFC_IO_ON_TXCMPLQ
                                      pring->txcmplq_cnt--
                                    unlock(ring_lock)
  cmd_flag =3D 0x200                <-- resurrects LPFC_IO_ON_TXCMPLQ
lpfc_els_abort()
  lock(ring_lock)
  if (cmd_flag & LPFC_IO_ON_TXCMPLQ)
    pring->txcmplq_cnt--          <-- double decrement / underflow

If that write-back restores LPFC_IO_ON_TXCMPLQ, the new check in
lpfc_els_abort() observes the bit still set and decrements the u16
pring->txcmplq_cnt a second time, underflowing it (and defeating the
LPFC_IO_ON_TXCMPLQ guard).

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213233022.8917=
8-1-nkirkland2304@gmail.com?part=3D9
