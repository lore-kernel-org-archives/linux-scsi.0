Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796457867;
	b=tF4bO2MGa+oeSC2Z4ISLpUUP8pE38K87aBDY4AeGfF17L7J7U/YTNeEvcHTYLh1A0Tta
	 7/VXOg4foEHSBK4sbd+Y3+Kgi5DQ0FB7u2U9G5AiaNv4jVFXwlKvs4CxWy+LhWYIdV21Q
	 RHjqcQJrYRd/coQwReJaza34PfB4FsZ0NrTzqDUNOusbFAOrV2WcUP3bRtP1e41HReCHu
	 FlpQ1mHv6jH+XDb+m+wivQChhKmAZvZTXbmdkKNo3WE29mRpt8d8eSoumO6Uhau2KV2+l
	 M3ZrKIuIzQyIQ2BfRXG0mSkhLdAnV86V4nkI34NADZSc4gooRR2umex6nVMns2PC0lw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796457867;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=xNlg0f8BZXqUWsI++9KyasCYi6irYQZ7snTGhFM/G1M=;
	b=RmvP4ZI5dPXHd5JlTVEdNk3fs5XTz/ZdzBFe/aZSh2omGcATMsJahgebAMiHVYwOlzHM
	 JnEcve713IRFNvvFsK8l5NBSzN70KJVtbA1IbknvVpr9Xug/asSaZI26zelOjbCfSiFaW
	 tW1HBeHR+HoyJkA+OinGR5yi1Drof4vDUTGrq7LTA2c3hyrdlR48ei395T6pzCAvA6Edf
	 BusmTm0SKiiwW88azGULL+LnIJLNvCNn7YqSHhW4ggGSgXAN+KEt9dWOHy8+NSeNWElez
	 LcfErRiIwuREmmwRFAV20skKy6RNeBAvhOlzapmMZMfaGSOOMyjmwZVMsvOeN5N5JEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ot15KeI5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1AA60606A322
	for <linux-scsi@vger.kernel.org>; Sat,  5 Dec 2026 08:04:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ot15KeI5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 976BB1F0092B;
	Sat,  5 Dec 2026 08:04:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796457866;
	bh=xNlg0f8BZXqUWsI++9KyasCYi6irYQZ7snTGhFM/G1M=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ot15KeI5MBhcGSOq7yVIpM8EI1eDa/JilvHMDNnUgbkul3YUzNP9kAisYjwHtUgA+
	 6OYuIk6SZDuHYFAdKDzDQo341ul6nLkduGakIZVzhPbYP1nRPt0ANyGZyQw74JicYF
	 YJxv8XLp39nclQGgxbLYSsMqJ986b8/tjhsGBC/5Wbj7C4bHQSefbrFX85TCagKDog
	 B2c329h7sWIYnsEzdGsyJc4c2AwK/rsvaishD2bDBLiLwyIuVRxq0OLgeL2PIToTOR
	 qzls7l6F6LGT+Ms3WATkdAqYFobl3d0H07Sor2HPHeYQl2NZAYDSbnEnNtgU4AI+At
	 1P4nCVLRZd5pw==
Message-ID: <sashiko-outbox-251254@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] scsi: lpfc: avoid post-loop iterator use in
 lpfc_sli_process_unsol_iocb()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ziheng Wei" <zihengw03@163.com>
Cc: linux-scsi@vger.kernel.org
In-Reply-To: <20261205074457.84293-1-zihengw03@163.com>
References: <20261205074457.84293-1-zihengw03@163.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sat, 05 Dec 2026 08:04:26 +0000
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] scsi: lpfc: lpfc_sli_process_unsol_iocb() dispatches orphaned
  CONT64 IOCB
--

commit 512b23b139e6040d1e5f73875f3035d605cf2039
Author: Ziheng Wei <zihengw03@163.com>

scsi: lpfc: avoid post-loop iterator use in lpfc_sli_process_unsol_iocb()

This commit sets iocbq =3D saveq when no matching entry is found on
pring->iocb_continue_saveq in lpfc_sli_process_unsol_iocb(), avoiding
post-loop iterator use when saveq->iocb.ulpStatus is not
IOSTAT_INTERMED_RSP.

> diff --git a/drivers/scsi/lpfc/lpfc_sli.c b/drivers/scsi/lpfc/lpfc_sli.c
> index 9173263c87f93..8bf28619d7d03 100644
> --- a/drivers/scsi/lpfc/lpfc_sli.c
> +++ b/drivers/scsi/lpfc/lpfc_sli.c
> @@ -3566,9 +3566,11 @@ lpfc_sli_process_unsol_iocb(struct lpfc_hba *phba,=
 struct lpfc_sli_ring *pring,
>  				break;
>  			}
>  		}
> -		if (!found)
> +		if (!found) {
>  			list_add_tail(&saveq->clist,
>  				      &pring->iocb_continue_saveq);
> +			iocbq =3D saveq;
> +		}
> =20
>  		if (saveq->iocb.ulpStatus !=3D IOSTAT_INTERMED_RSP) {
>  			list_del_init(&iocbq->clist);

[Severity: Medium]
Should an orphaned CMD_IOCB_RCV_CONT64_CX IOCB be dispatched as a standalone
sequence here?

Reaching the ulpStatus !=3D IOSTAT_INTERMED_RSP branch with !found only hap=
pens
for a CMD_IOCB_RCV_CONT64_CX continuation whose sequence head is missing fr=
om
pring->iocb_continue_saveq.  Setting iocbq =3D saveq queues and immediately
unlinks saveq, then falls through to process it as a sequence-start IOCB.

Downstream code assumes saveq is a sequence-start IOCB.  NPIV vport lookup
skips CMD_IOCB_RCV_CONT64_CX and leaves traffic on phba->pport, and handlers
like lpfc_els_unsol_buffer() parse mid-sequence payload bytes as an ELS
command while reading rcv_seq64 word 5 fields as the remote NPort DID.

If lpfc_complete_unsol_iocb() finds no matching handler, returning 1 also
leaks saveq->cmd_dmabuf and saveq->bpl_dmabuf.

When !found and saveq->iocb.ulpStatus !=3D IOSTAT_INTERMED_RSP, freeing
saveq->cmd_dmabuf and saveq->bpl_dmabuf with lpfc_in_buf_free() and returni=
ng
1 would drop the orphaned continuation IOCB instead of dispatching it.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261205074457.8429=
3-1-zihengw03@163.com?part=3D1
