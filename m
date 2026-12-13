Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797203708;
	b=5jtr8xkdJAePxGN/wr1+4IG0RTz/rUqXeknrpPISkKF7yH+a7iME+6zpGqlCs9lUJEM7
	 2Qrw96Sb19MceplKv0bwx8Lh2F+4p6JEFFOMdKVInZAkeXnB/AcG71n5HF3+CmBjCB9rU
	 uUOkP2u/eME7lK903OrHOZUh5KMWKYroCEQQvy8bEPiWVOtE6Q6Hsmq4vteQ600wF8ho4
	 jPsn5xyfmewXEYIVRw2GJA887dS8gWy0uSO/1eWc492gvJxXly53MET/EA8TzvzXZu3qe
	 5mszU2Z+egL/4k7Vlin+rTzAD/S7ClB6BdKV9/rPOP521XFSKfCszsognvC+yERp04A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797203708;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=+xSTODdhM4RGDUjbZAjpy4ZdSlqc2bMzeIgvT/4zOoE=;
	b=2RoD3VXfz09KSeQHoMjKygweWulF/CewC1MCjt6NPlaXwZDKRmgZUSzypb8OjR0v/gJE
	 hr/DLLob0Tb85SOGqiWBAirpmeC6nxzKVGfC6n5GGMvfPW5usfz3urC16LS9GN0z8ssng
	 PaxTxJOWq2oascN9HI02f+bh/wmVv/MIU3qsg+EwKOSB+3zHQs/6U/ArSfehljD3vSrJO
	 xkbM7GRgQIdzUMQ5zYelkkjjDgo4qot21uT/7hzFLJA6ZnJrbGKcEo6kYe7cTgUIO4ivs
	 AQHJer+h1Hf3Se/AJ0Nn9tSe2gS/mn1rVY0UPdO54oYAvcMCaT9Sp0VsiOGTAUuvAcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BKj2CB8+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83408606A31D
	for <linux-scsi@vger.kernel.org>; Sun, 13 Dec 2026 23:15:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BKj2CB8+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4A6D71F00936;
	Sun, 13 Dec 2026 23:15:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797203708;
	bh=+xSTODdhM4RGDUjbZAjpy4ZdSlqc2bMzeIgvT/4zOoE=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=BKj2CB8+9wlQzX0RoaUuEIUylX/Upoipfrt+nkBRB5m+yippFEI5qrGPOYt4xfBkw
	 ENokx/DvaMxaa2oUpTBLazi6LX4g4K3gRKtWsMrILGDfXjT86IkCIESqGAUmucf2Ax
	 p8l0BhZSzZD6qSz2GAl+EhsT0AFuHefamCEJ55Eod8vq5gksz2k4NePLRv1R86EVV+
	 2TiTHXruHUiN6D6BIvmh2SU5+cEvoCtBQK6UXedp7xk6NUGFDdjuK5vtOeOQYhRL93
	 eRhbtqtDj61AOE2Yuu3Kz5dm50jbWHOg5oMyZy+GFXsu8H8oUABHR74ZCc9iDewK3X
	 a6am4IMR+B/Tw==
Message-ID: <sashiko-outbox-267422@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 06/16] lpfc: Range check user provided tag before use in
 lpfc_issue_ct_rsp
Reply-To: sashiko-reviews@lists.linux.dev
To: "Nigel Kirkland" <nkirkland2304@gmail.com>, linux-scsi@vger.kernel.org
In-Reply-To: <20261213233022.89178-7-nkirkland2304@gmail.com>
References: <20261213233022.89178-1-nkirkland2304@gmail.com>
 <20261213233022.89178-7-nkirkland2304@gmail.com>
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
Date: Sun, 13 Dec 2026 23:15:07 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] lpfc: unconditional tag check in lpfc_bsg_send_mgmt_rsp()
  rejects SLI-3 tags
- [Low] lpfc: missing Fixes trailer for unchecked ct_ctx tag indexing
  bug fix
--

commit 2fa86e772cda3497070949df3d7948962f3c7c59
Author: Nigel Kirkland <nkirkland2304@gmail.com>

> lpfc: Range check user provided tag before use in lpfc_issue_ct_rsp
>
>         A user provided 'tag' is now range checked in
>         lpfc_bsg_send_mgmt_rsp before calling lpfc_issue_ct_rsp
>         where it is used.
>
> Signed-off-by: Nigel Kirkland <nkirkland2304@gmail.com>

[Severity: Low]
This looks like a bug fix for unchecked phba->ct_ctx[tag] indexing.
Should this include:

  Fixes: 3b5dd52aaffd ("[SCSI] lpfc 8.3.8: (BSG4) Add new vendor specific B=
SG Commands")

> diff --git a/drivers/scsi/lpfc/lpfc_bsg.c b/drivers/scsi/lpfc/lpfc_bsg.c
> index 4d3759bf4d17a..5441fd88a0084 100644
> --- a/drivers/scsi/lpfc/lpfc_bsg.c
> +++ b/drivers/scsi/lpfc/lpfc_bsg.c
> @@ -1600,6 +1600,12 @@ lpfc_bsg_send_mgmt_rsp(struct bsg_job *job)
>  	/* in case no data is transferred */
>  	bsg_reply->reply_payload_rcv_len =3D 0;
> =20
> +	/* validate tag is within range */
> +	if (tag >=3D LPFC_CT_CTX_MAX) {
> +		rc =3D -ERANGE;
> +		goto send_mgmt_rsp_exit;
> +	}
> +
>  	if (!reqbfrcnt || (reqbfrcnt > (80 * BUF_SZ_4K))) {
>  		rc =3D -ERANGE;
>  		goto send_mgmt_rsp_exit;

[Severity: Medium]
Does this reject valid management responses on SLI-3 adapters?

On SLI-4 adapters, lpfc_bsg_ct_unsol_event() returns a phba->ct_ctx[]
index in 0..LPFC_CT_CTX_MAX - 1.  On SLI-3 adapters, it returns the
16-bit hardware ulpContext from get_job_ulpcontext() instead.

Checking tag >=3D LPFC_CT_CTX_MAX (64) unconditionally fails valid SLI-3
responses with -ERANGE whenever firmware assigns a ulpContext >=3D 64,
even though lpfc_issue_ct_rsp() passes tag directly to
lpfc_sli_prep_xmit_seq64() on SLI-3.

Gating the LPFC_CT_CTX_MAX check on phba->sli_rev =3D=3D LPFC_SLI_REV4 (and
checking tag <=3D U16_MAX on SLI-3) would preserve SLI-3 support, provided
the unconditional phba->ct_ctx[tag] lookup in lpfc_issue_ct_rsp() is
also moved under phba->sli_rev =3D=3D LPFC_SLI_REV4.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213233022.8917=
8-1-nkirkland2304@gmail.com?part=3D6
