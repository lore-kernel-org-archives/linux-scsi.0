Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797204732;
	b=YHox99Wh5A5ob3dH05c9BHbeGnUaCFFk9XN1PKjzPLjHnRAaLOETI+mDo63Nag7pk7GJ
	 0bw+fKYKe1e7jTxsWq19OLJAo0831cA1PjDdi4smQIOVQ6EW3fX771lFCq09nixuAQpWy
	 2EtRwYso+PJM1Jr5ZxGvNdUr2ZmpNFCegQpJ5tnIp4/qUy3s5SntnPVUjgU/gNqS1MvLv
	 FVt9M/IUO7oFncji6QOgbM+bpkin9Bjzuu4okK+CkJc4AUgNo+AmRMQITBL5hmaHIqUHf
	 q/CJdJN++Qu+/VANSkNRi8NOzEjttkF8tTKc/su4+Q3I5rljDAZLoUF8IQiL69Lzydw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797204732;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=6iNAfod2NVGCDFWwUHxeDRHkqOauYX7/FS8hSQtg2w8=;
	b=mtsDWW2B5qcdl5QOftkUiUZSAKNUlsPpRdReEPdIL185XKoQPQ/LGivXjVRsWN3TNL24
	 A6s68TwhErZtwAjK5VJiM4wtcSS17JjdrtAjr6OmVp/7rq/94OJ7jFgfA8eDfwSrkw6YF
	 VbXR+Ub3boRvWrBrzHjiA9CAaXXprvGdDr0yhbrgTrMkt+dj5diHlav3JeFV9prUtMuOG
	 RCrWVv6mNb7E5IlJmApo+uvCv3OyqF1tYg9UlIbPAWjQ7MiaBoCEoaM919KDSy8zwvjdq
	 YSpqxISBena+gaMrHQlpc/pn5bpIoqIjA1nBOIH7fzs0XjHfLckNxT1WrZUvqedNqAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mYbMj7UZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 799DA606A31D
	for <linux-scsi@vger.kernel.org>; Sun, 13 Dec 2026 23:32:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mYbMj7UZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 422581F00936;
	Sun, 13 Dec 2026 23:32:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797204732;
	bh=6iNAfod2NVGCDFWwUHxeDRHkqOauYX7/FS8hSQtg2w8=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=mYbMj7UZjSa5j9R0LvHZJBcO+3Ua+E6qNwiw2S4DYQgQbadnSuOYjS6atMu3o5v3O
	 CjwsCOv7qTy6ErsFnucaXwL8wz2VrkVbtWaFTzTMVqPBszhOrtReL9tqa/Nlaf++Oe
	 XLZbV7VureA95RpceyzDh9jS7zRHTAPno25GfBv9jEg0ZOucnuFV3ytzyJD4EkOSxn
	 T0+RGGHg0kksQp/KXuEaaYHmsAt4XswrJUE63aVnqYdV3ofydKjQqlaU1XGPtHrJaE
	 Zq9UdAIQgtt4Sfv5aOTNMr+dYfVi0e38/W2swaR03SnC7aoxRHdiHePyXkgXeQkj4n
	 iiYifTybMHnhQ==
Message-ID: <sashiko-outbox-267453@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 12/16] lpfc: Strengthen non-atomic checks before
 decrementing nodelist refcnt
Reply-To: sashiko-reviews@lists.linux.dev
To: "Nigel Kirkland" <nkirkland2304@gmail.com>, linux-scsi@vger.kernel.org
In-Reply-To: <20261213233022.89178-13-nkirkland2304@gmail.com>
References: <20261213233022.89178-1-nkirkland2304@gmail.com>
 <20261213233022.89178-13-nkirkland2304@gmail.com>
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
Date: Sun, 13 Dec 2026 23:32:11 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] scsi: lpfc: spin_unlock_irq() in lpfc_cmpl_els_flogi()
  re-enables IRQs
- [Low] scsi: lpfc: missing Fixes trailers for three pre-existing bug
  fixes
--

commit fd7c45e58123e9c26e3a7785b9c2f0d348cb26e6
Author: Nigel Kirkland <nkirkland2304@gmail.com>

> lpfc: Strengthen non-atomic checks before decrementing nodelist refcnt
>
>         Add locking to strengthen non-atomic checks before nodelist
>         reference count puts in lpfc_cmpl_els_flogi and
>         lpfc_sli4_seq_abort_rsp.
>
>         Add a test for NVME transport registration before dropping
>         the node in lpfc_cmpl_els_rsp.
>
> Signed-off-by: Nigel Kirkland <nkirkland2304@gmail.com>

[Severity: Low]
This fixes three pre-existing bugs.  Should it include Fixes tags for
the commits that introduced them?

  Fixes: 07caedc6a388 ("scsi: lpfc: Fix reusing an ndlp that is marked NLP_=
DROPPED during FLOGI")
  Fixes: 900db34ad265 ("scsi: lpfc: Add condition to delete ndlp object aft=
er sending BLS_RJT to an ABTS")
  Fixes: db651ec22524 ("scsi: lpfc: Correct used_rpi count when devloss tmo=
 fires with no recovery")

> diff --git a/drivers/scsi/lpfc/lpfc_els.c b/drivers/scsi/lpfc/lpfc_els.c
> index 3a31b2df97d9e..db33bba891b3c 100644
> --- a/drivers/scsi/lpfc/lpfc_els.c
> +++ b/drivers/scsi/lpfc/lpfc_els.c
> @@ -935,11 +935,14 @@ lpfc_cmpl_els_flogi(struct lpfc_hba *phba, struct l=
pfc_iocbq *cmdiocb,
>  		 * trigger the release of the node.  Make sure the ndlp
>  		 * is marked NLP_DROPPED.
>  		 */
> -		if (!test_bit(NLP_IN_DEV_LOSS, &ndlp->nlp_flag) &&
> -		    !test_bit(NLP_DROPPED, &ndlp->nlp_flag) &&
> -		    !(ndlp->fc4_xpt_flags & SCSI_XPT_REGD)) {
> -			set_bit(NLP_DROPPED, &ndlp->nlp_flag);
> +		spin_lock_irq(&ndlp->lock);
> +		if (!(ndlp->fc4_xpt_flags & SCSI_XPT_REGD) &&
> +		    !test_bit(NLP_IN_DEV_LOSS, &ndlp->nlp_flag) &&
> +		    !test_and_set_bit(NLP_DROPPED, &ndlp->nlp_flag)) {
> +			spin_unlock_irq(&ndlp->lock);
>  			lpfc_nlp_put(ndlp);
> +		} else {
> +			spin_unlock_irq(&ndlp->lock);
>  		}
>  		goto out;
>  	}
> @@ -1018,11 +1021,14 @@ lpfc_cmpl_els_flogi(struct lpfc_hba *phba, struct=
 lpfc_iocbq *cmdiocb,
>  		 * registered with the SCSI transport, remove the initial
>  		 * reference to trigger node release.
>  		 */
> -		if (!test_bit(NLP_IN_DEV_LOSS, &ndlp->nlp_flag) &&
> -		    !test_bit(NLP_DROPPED, &ndlp->nlp_flag) &&
> -		    !(ndlp->fc4_xpt_flags & SCSI_XPT_REGD)) {
> -			set_bit(NLP_DROPPED, &ndlp->nlp_flag);
> +		spin_lock_irq(&ndlp->lock);
> +		if (!(ndlp->fc4_xpt_flags & SCSI_XPT_REGD) &&
> +		    !test_bit(NLP_IN_DEV_LOSS, &ndlp->nlp_flag) &&
> +		    !test_and_set_bit(NLP_DROPPED, &ndlp->nlp_flag)) {
> +			spin_unlock_irq(&ndlp->lock);
>  			lpfc_nlp_put(ndlp);
> +		} else {
> +			spin_unlock_irq(&ndlp->lock);
>  		}
> =20
>  		lpfc_printf_vlog(vport, KERN_WARNING, LOG_ELS,

[Severity: Medium]
Can these spin_unlock_irq(&ndlp->lock) calls re-enable interrupts while
phba->port_list_lock is held?

lpfc_els_flush_all_cmd() holds phba->port_list_lock with interrupts
disabled across lpfc_els_flush_cmd(), which synchronously invokes
lpfc_cmpl_els_flogi():

lpfc_els_flush_all_cmd()
  spin_lock_irq(&phba->port_list_lock)
  lpfc_els_flush_cmd()
    lpfc_sli_cancel_iocbs()
      lpfc_cmpl_els_flogi()
        spin_unlock_irq(&ndlp->lock)    <-- re-enables interrupts
        <hardirq>
          lpfc_find_vport_by_vpid()
            spin_lock_irqsave(&phba->port_list_lock, ...)  <-- deadlocks

Because interrupt paths take phba->port_list_lock via
lpfc_find_vport_by_vpid(), re-enabling interrupts here triggers lockdep
warnings and can self-deadlock on the same CPU.  Using
spin_lock_irqsave() and spin_unlock_irqrestore() here, as in
lpfc_cmpl_els_fdisc() and lpfc_sli4_seq_abort_rsp(), would preserve the
caller's interrupt state.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213233022.8917=
8-1-nkirkland2304@gmail.com?part=3D12
