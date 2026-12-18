Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797613448;
	b=LZvmb1o3hetbeHOnFGN5lrsLOs7p9PyoWE1CJpW+W0c+dLq4xOk9dvmb+WGXbY5pNWcO
	 hux4Krj2G5O3fzgmvVCGcooqMTVI0Wbk6keDVBnPLMCxMEokCLLumVy5Bb6Hgrda7jEfy
	 CrdoSPy8ciZwrfJNraYxD4PMt0BeZZRkoimPRDEeh51dIsaC439O6/jFuGVt+yjK5H5tQ
	 4cDEI3jYS3LBjSaiWsSQY6a41wQPq3j8O/HQ8Pl8ZsOnY1UckwHnVHOpt5VX0kOt2vfcg
	 mRT3RI724cHwFk3a2JeBMeQ7fSpzA4Dwddttxe+TUKbWJjjT2aBuh6lzUJ+K9ZKYimQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797613448;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=S94hRsYk+sDfp/03LF3muyKn5X7uCB/o4y8s+XLRB7w=;
	b=HkdoLgDIi1EcZTfWfefTuMr75ABl0TSQywOADFDTPSsbxl2spZTjaJlsFBjZOwmdvYeb
	 5Fs/5wKRgKzAVepRnV27zr/c5yoLL+OZkPCu+9GkfCU1yRDMkkVjMiBp9lGMtte9/59G5
	 8MXxAMTWRbpUe5ZGSzv26JlJWUMNtioeX/Etn6Hek9HGW7iwknj0rjZfVs1JRUH0ZJ++h
	 UcYRBxCHbZdnWO6fesHVB+/IP0gmzlSsCLXWtd/vHRApfifAfsKisuUDLk7V/v/U+czVU
	 J8A9MSmexjVfVmhtnEuavSkXxd2Dl+ugWvlGtsrat4S/6jeKnWaUzpzTc+2lGqfBg3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="fA4/qUcl";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7AD0F606A69B
	for <linux-scsi@vger.kernel.org>; Fri, 18 Dec 2026 17:04:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fA4/qUcl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 440411F008B0;
	Fri, 18 Dec 2026 17:04:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797613448;
	bh=S94hRsYk+sDfp/03LF3muyKn5X7uCB/o4y8s+XLRB7w=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=fA4/qUclePC3TwJX7/688XTaj1D94uIhdjoUt2IHGtdeb4KYx7IG2dQcQ++Fq1n8M
	 8B1+tUv5u75sIvefycVtHYeDgBZr8b3irHSV1Vr2ATfN4ovglBFZjxT7pofG+YRZwG
	 0PJnP+yVjkq/ejd4CJpn9ijwdaCiWC8kf/aGJRRKEsvX5n3tOSn5drvKLgmdwEpYa4
	 CBXczXumyKXKV39ik2WzUWJ+p4X8musYfYjn/fi0MY6a4ofQypPhY3EUUx/lgEHFAH
	 igs0kPVw43dVZO7DdG7kRF9MsgOj0qm95QAL8POIe9fe/BcTkAe1vH9t9b+DP3bGO2
	 8asOw3IpF/KYg==
Message-ID: <sashiko-outbox-278256@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] scsi: lpfc: Fix hbalock and buf_lock order in
 lpfc_sli_abort_taskmgmt()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Sasha Levin" <sashal@kernel.org>
Cc: linux-scsi@vger.kernel.org
In-Reply-To: <20261218164808.3544376-1-sashal@kernel.org>
References: <20261218164808.3544376-1-sashal@kernel.org>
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
Date: Fri, 18 Dec 2026 17:04:07 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] scsi: lpfc: missing flush/teardown re-check in
  lpfc_sli_abort_taskmgmt()
--

commit 431afa9f47a3b3c1c7b6454518c02185c292babd
Author: Sasha Levin <sashal@kernel.org>

scsi: lpfc: Fix hbalock and buf_lock order in lpfc_sli_abort_taskmgmt()

This commit avoids an ABBA deadlock between phba->hbalock and
lpfc_cmd->buf_lock in lpfc_sli_abort_taskmgmt() by using spin_trylock()
on buf_lock and dropping hbalock to sleep briefly before retrying on
contention.

> diff --git a/drivers/scsi/lpfc/lpfc_sli.c b/drivers/scsi/lpfc/lpfc_sli.c
> index 26c9f5721340f..1e40916a99eae 100644
> --- a/drivers/scsi/lpfc/lpfc_sli.c
> +++ b/drivers/scsi/lpfc/lpfc_sli.c
> @@ -12894,7 +12894,14 @@ lpfc_sli_abort_taskmgmt(struct lpfc_vport *vport=
, struct lpfc_sli_ring *pring,
> =20
>  		/* Guard against IO completion being called at same time */
>  		lpfc_cmd =3D container_of(iocbq, struct lpfc_io_buf, cur_iocbq);
> -		spin_lock(&lpfc_cmd->buf_lock);
> +		if (!spin_trylock(&lpfc_cmd->buf_lock)) {
> +			/* buf_lock nests outside hbalock, let its holder go */
> +			spin_unlock_irqrestore(&phba->hbalock, iflags);
> +			usleep_range(10, 20);
> +			spin_lock_irqsave(&phba->hbalock, iflags);
> +			i--;
> +			continue;
> +		}
> =20
>  		if (!lpfc_cmd->pCmd) {
>  			spin_unlock(&lpfc_cmd->buf_lock);

[Severity: Medium]
Can dropping phba->hbalock and sleeping here race with I/O ring flush or
SLI-4 queue teardown?

lpfc_sli_abort_taskmgmt() checks HBA_IOQ_FLUSH only once before taking
phba->hbalock.  Previously, holding phba->hbalock across the whole scan
prevented lpfc_sli4_queue_destroy() from advancing mid-scan.  During a
concurrent PCI reset, lpfc_sli_flush_io_rings() sets HBA_IOQ_FLUSH and
cancels IOCBs under buf_lock, which directly induces the trylock failure:

CPU0                                  CPU1
lpfc_sli_abort_taskmgmt()
  test_bit(HBA_IOQ_FLUSH) -> 0
  spin_lock_irqsave(&phba->hbalock)
                                      lpfc_sli4_prep_dev_for_reset()
                                        lpfc_sli_flush_io_rings()
                                          set_bit(HBA_IOQ_FLUSH)
                                          ... -> lpfc_fcp_io_cmd_wqe_cmpl()
                                            spin_lock(&lpfc_cmd->buf_lock)
  spin_trylock(&lpfc_cmd->buf_lock) -> 0
  spin_unlock_irqrestore(&phba->hbalock)
  usleep_range(10, 20)
                                        lpfc_sli4_queue_destroy()
                                          spin_lock_irq(&phba->hbalock)
                                          sli_flag |=3D LPFC_QUEUE_FREE_INIT
                                          spin_unlock_irq(&phba->hbalock)
                                          lpfc_sli4_release_hdwq()
  spin_lock_irqsave(&phba->hbalock)
  hdwq[...].io_wq->pring  <-- use-after-free / NULL dereference

When CPU0 wakes up and continues scanning without re-checking
HBA_IOQ_FLUSH or LPFC_QUEUE_FREE_INIT, it can dereference freed or
NULL SLI-4 queue structures or submit ABTS WQEs to a resetting HBA.
Re-checking both flags after reacquiring phba->hbalock and breaking out
of the loop if either is set should close this window.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218164808.3544=
376-1-sashal@kernel.org?part=3D1
