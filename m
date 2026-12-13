Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797203807;
	b=K1WPiM0iKhQtlvPBLyWwXbjbEDddv92vq+sBr+LIhq0AwO5QGUO4gIs8mSO/pIdEqpKv
	 AXy93Z49nQoC+jh6aIXA3fWehemYK0KXg4jzm0eugUBIH0/Tgybmgb7eBfRQGBRYcIOt+
	 mKghzIHxNt4Yjb5nttJNcmTWhLd6Q8WK96jAEnGHqPT7VyYOIWxGQsHU6HjBtYc0nGevN
	 szuGNw7R6rqeu9ndroSX6tbr9wqjyaqS4AcBDllY2MqLoFAN+O5noihyJAvSc5DYr81HX
	 ya4XM+Od6XtVTXNIPEaXQ1QBpxx+qd1JYbrA1zotZJlATa7W5g9fXwIAJhpqnuHwLIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797203807;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=T6AVipe59YMm+mPBz+/Otg42m2/BMYDmcicyf58gpAY=;
	b=a0IzEypmlJzmP870aAz+faP2JPTCpYN7HSZurMzcv4hexyfe1aenEr3v6QDNczPt9R99
	 eQUBgzyXwY8Ag0edk1hAyfJ2ApcLaavMz2AFhfpt/fbM+n8FxsfswIPMCzHbnKixM5DE0
	 7sFLY03rC3Ot5ntu20J/irsi6hcGP3eTfb3QskVwL9AMeFx42hQwdVfrygkw4NQx3LCXo
	 Gk9hHQ7fvMgh9oN76kRPCQm5mWgIbLvQAGDxUpvWqfAa07oBEChwaafsu5untqDWldpAs
	 exMJUotL96laWiPhEcxqGTrvbHsBZMIGpTAX2d9ItO+CEvujw3QzsTER3Non+EAJUJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CAZ5Ipb3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 493C1606A31D
	for <linux-scsi@vger.kernel.org>; Sun, 13 Dec 2026 23:16:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CAZ5Ipb3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CA4B71F00936;
	Sun, 13 Dec 2026 23:16:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797203806;
	bh=T6AVipe59YMm+mPBz+/Otg42m2/BMYDmcicyf58gpAY=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=CAZ5Ipb33IGvIDh+5eHQ16JTX9jrz+ZPwKYyRaxSJUyw2l/nFeo4T0jqZMxgOHG77
	 8m72axyegX5/jjDv4YG3R0+xcu8UlpO+EXtZhcCx4EErKQT+9weSaU4AVl95AaOz9e
	 v/aUVeIWUOMUplRmf9cL2galN5wA3XNyQdr9FwdDyb0GxA0Wjhm91UbDyhVsX2ssGl
	 AgyBOO1nc+B7JNfkJr9Suk6Br33XJY8W8/UYJivh5W/NAsy2Zvcyzv1SJOwZw/nu3K
	 oDPObcUmaGsVkHnrAsIbMtfvR9ijm4oQjEavY7o7wqEARha3la/GteCQkZN1Vcttha
	 ZTmyv+x38ElQA==
Message-ID: <sashiko-outbox-267425@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 05/16] lpfc: Improve lpfc_issue_ct_rsp error exit paths
Reply-To: sashiko-reviews@lists.linux.dev
To: "Nigel Kirkland" <nkirkland2304@gmail.com>, linux-scsi@vger.kernel.org
In-Reply-To: <20261213233022.89178-6-nkirkland2304@gmail.com>
References: <20261213233022.89178-1-nkirkland2304@gmail.com>
 <20261213233022.89178-6-nkirkland2304@gmail.com>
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
Date: Sun, 13 Dec 2026 23:16:46 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] lpfc: unlocked job->dd_data clear in lpfc_issue_ct_rsp()
  races with timeout
- [Low] lpfc: missing Fixes trailers for lpfc_issue_ct_rsp() bug fixes
--

commit 361b2eaeee5eba36fb3d8590fc5e5f02c7947e54
Author: Nigel Kirkland <nkirkland2304@gmail.com>

> lpfc: Improve lpfc_issue_ct_rsp error exit paths
>
>         Multiple corrections are made to lpfc_issue_ct_rsp
>         error exit paths.
>         - Add missing node refcnt release in exit path.
>         - Two -IOCB_ERROR status returns are changed to IOCB_ERROR.
>           The caller only checks for SUCCESS or otherwise.
>         - Set job->dd-data to NULL in lpfc_issue_ct_rsp error exit
>           path before dd_data is freed to avoid potential bad access
>           in the event of a race with a BSG_TIMEOUT.
>
> Signed-off-by: Nigel Kirkland <nkirkland2304@gmail.com>

[Severity: Low]
This fixes concrete error-path bugs in lpfc_issue_ct_rsp().  Should this
include the corresponding Fixes tags?

  Fixes: 4430f7fd09ec ("scsi: lpfc: Rework locations of ndlp reference taki=
ng")
  Fixes: 9940b97bb30d ("[SCSI] lpfc 8.3.22: Add support for PCI Adapter Fai=
lure")
  Fixes: a33c4f7bff84 ("[SCSI] scsilpfc 8.3.38: Fixed bsg timeout handling =
issues that would result in crashes")

> diff --git a/drivers/scsi/lpfc/lpfc_bsg.c b/drivers/scsi/lpfc/lpfc_bsg.c
> index 7354ae9ba8e51..4d3759bf4d17a 100644
> --- a/drivers/scsi/lpfc/lpfc_bsg.c
> +++ b/drivers/scsi/lpfc/lpfc_bsg.c

[ ... ]

> @@ -1542,7 +1542,9 @@ lpfc_issue_ct_rsp(struct lpfc_hba *phba, struct bsg=
_job *job, uint32_t tag,
> =20
>  	if (phba->cfg_poll & DISABLE_FCP_RING_INT) {
>  		if (lpfc_readl(phba->HCregaddr, &creg_val)) {
> -			rc =3D -IOCB_ERROR;
> +			job->dd_data =3D NULL;
> +			lpfc_nlp_put(ndlp);
> +			rc =3D IOCB_ERROR;
>  			goto issue_ct_rsp_exit;
>  		}
>  		creg_val |=3D (HC_R0INT_ENA << LPFC_FCP_RING);

[Severity: Medium]
Can clearing job->dd_data here without phba->ct_ev_lock still race with
lpfc_bsg_timeout() and cause a use-after-free on dd_data?

bsg_queue_rq() starts the request timer via blk_mq_start_request() before
calling job_fn(), so lpfc_bsg_timeout() can run concurrently with
lpfc_issue_ct_rsp().  Both lpfc_bsg_timeout() and lpfc_issue_ct_rsp_cmp()
synchronize access to job->dd_data under phba->ct_ev_lock, whereas
lpfc_issue_ct_rsp() publishes job->dd_data before the DISABLE_FCP_RING_INT
block and clears it here (as well as on the lpfc_sli_issue_iocb() failure
path) without taking phba->ct_ev_lock:

CPU0                            CPU1
lpfc_issue_ct_rsp()
  job->dd_data =3D dd_data
  lpfc_readl() fails
                                lpfc_bsg_timeout()
                                  spin_lock_irqsave(&phba->ct_ev_lock)
                                  dd_data =3D job->dd_data
  job->dd_data =3D NULL
  lpfc_sli_release_iocbq(...)
  kfree(dd_data)
                                  dd_data->set_job =3D NULL  <-- use-after-=
free

Even if lpfc_bsg_timeout() finishes reading dd_data first, ctiocb can be
reallocated from the pool to another in-flight command before
lpfc_bsg_timeout() takes phba->hbalock, causing it to abort the wrong IOCB
and double-complete the job.

Publishing job->dd_data after the DISABLE_FCP_RING_INT block avoids exposing
dd_data on the lpfc_readl() failure path, and clearing job->dd_data under
phba->ct_ev_lock before releasing ctiocb and freeing dd_data closes the rac=
e.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213233022.8917=
8-1-nkirkland2304@gmail.com?part=3D5
